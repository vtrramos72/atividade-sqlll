-- COMANDOS DDL: LINGUAGEM DE DEFINIÇÃO DE DADOS
/*
    CREATE: CRIAR
    ALTER: ALTERAR/MODIFICAR
    DROP: EXCLUIR


    constraints: PRIMARY KEY, NOT NULL, DEFAULT, UNIQUE
*/

-- Tabela para representar um aluno
CREATE TABLE tbl_aluno(
    id_aluno SERIAL PRIMARY KEY,
    nome VARCHAR(15) NOT NULL,
    sobrenome VARCHAR(45) NOT NULL,
    idade INT NOT NULL,
    telefone VARCHAR(11) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    data_nasc DATE NOT NULL,
    criado_em DATE DEFAULT CURRENT_DATE
)
-- Tabela para representar o professor

CREATE TABLE tbl_professor(
    id_professor SERIAL PRIMARY KEY,
    nome VARCHAR(15) NOT NULL,
    sobrenome VARCHAR(45) NOT NULL,
    telefone VARCHAR(11) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    data_nasc DATE NOT NULL,
    criado_em DATE DEFAULT CURRENT_DATE,
    salario DECIMAL(10, 2) NOT NULL
)

-- Alterar as tabelas adicionando UNIQUE para as colunas cpf.
ALTER TABLE tbl_aluno ADD CONSTRAINT tbl_aluno_uniqueCpf
UNIQUE (cpf);

ALTER TABLE tbl_professor ADD CONSTRAINT tbl_professor_uniqueCpf
UNIQUE (cpf);

-- Tabela para representar um curso
CREATE TABLE tbl_curso(
    id_curso SERIAL PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    descricao TEXT DEFAULT 'Sem informações adicionais',
    carga_horaria INT NOT NULL,
    criado_em DATE DEFAULT CURRENT_DATE
);


/*
    COMANDOS DML: LINGUAGEM DE MANIPULAÇÃO DE DADOS

    INSERT INTO: Cadastrar instâncias de dados nas tabelas
    UPDATE SET: Atualizar os dados
    DELETE FROM: Excluir os dados
*/

-- Inserção de dados na tabela tbl_curso


--  TABELA DDL


CREATE TABLE autores (
    id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

CREATE TABLE livros (
    id INT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    ano_publicacao INT,
    genero VARCHAR(50),
    fk_autor INT,
    FOREIGN KEY (fk_autor) REFERENCES autores(id)
);

CREATE TABLE alunos (
    id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    curso VARCHAR(100),
    matricula VARCHAR(20) UNIQUE
);

CREATE TABLE emprestimos (
    id INT PRIMARY KEY,
    fk_aluno INT,
    fk_livro INT,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    FOREIGN KEY (fk_aluno) REFERENCES alunos(id),
    FOREIGN KEY (fk_livro) REFERENCES livros(id)
);


-- INSERÇÃO DE DADOS DML

-- AUTORES
INSERT INTO autores VALUES
(1, 'João', 'Brasileiro'),
(2, 'Jhon', 'Britânico'),
(3, 'Clara', 'Brasileira');

-- LIVROS
INSERT INTO livros VALUES
(1, 'Classicos', 1990, 'Carros', 1),
(2, '1990', 1990, 'Ficção', 2),
(3, 'A Hora da Estrela', 1977, 'Romance', 3);

-- ALUNOS
INSERT INTO alunos VALUES
(1, 'Ana Silva', 'Engenharia', '2023001'),
(2, 'Carlos Souza', 'Direito', '2023002'),
(3, 'Mariana Costa', 'Administração', '2023003');

-- EMPRÉSTIMOS
INSERT INTO emprestimos VALUES
(1, 1, 1, '2025-01-10', '2025-01-20'),
(2, 2, 2, '2025-01-15', NULL),
(3, 3, 3, '2025-01-18', '2025-01-25');
