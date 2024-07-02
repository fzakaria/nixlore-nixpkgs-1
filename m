From: "ethanniser" <ethanniser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: DSPy (language model framework)
Date: Tue, 02 Jul 2024 16:59:24 +0000
Message-ID: <323924.c2203847485@nixpkgs.nixlore.dev>
In-Reply-To: <323924@nixpkgs.nixlore.dev>
References: <323924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323924#issuecomment-2203847485
X-GitHub-Login: ethanniser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  lib,
  python3,
  fetchPypi,
}:
python3.pkgs.buildPythonApplication rec {
  pname = "dspy";
  version = "2.4.10";
  pyproject = true;

  src = fetchPypi {
    pname = "dspy-ai";
    inherit version;
    hash = "sha256-lAGfHQ8M2iKvHZ1xcil/yAAqhZoPCqUb68gR9N0fDxQ=";
  };

  nativeBuildInputs = [
    python3.pkgs.setuptools
    python3.pkgs.wheel
  ];

  propagatedBuildInputs = with python3.pkgs; [
    backoff
    datasets
    jinja2
    joblib
    openai
    optuna
    pandas
    pydantic
    regex
    requests
    rich
    structlog
    tqdm
    ujson
  ];

  passthru.optional-dependencies = with python3.pkgs; {
    aws = [
      boto3
    ];
    chromadb = [
      chromadb
    ];
    docs = [
      autodoc_pydantic
      docutils
      furo
      m2r2
      myst-nb
      myst-parser
      sphinx
      sphinx-autobuild
      sphinx-automodapi
      sphinx-reredirects
      sphinx_rtd_theme
    ];
    epsilla = [
      pyepsilla
    ];
    fastembed = [
      fastembed
    ];
    marqo = [
      marqo
    ];
    milvus = [
      pymilvus
    ];
    pinecone = [
      pinecone-client
    ];
    postgres = [
      pgvector
      psycopg2
    ];
    qdrant = [
      fastembed
      qdrant-client
    ];
    weaviate = [
      weaviate-client
    ];
  };

  pythonImportsCheck = ["dspy_ai"];

  meta = with lib; {
    description = "The framework for programming—not prompting—foundation models";
    downloadPage = "https://github.com/stanfordnlp/dspy";
    homepage = "https://dspy-docs.vercel.app/";
    license = licenses.mit;
  };
}
```

got to this but this cant get it to load in python
