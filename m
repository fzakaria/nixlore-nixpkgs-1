From: "ethanniser" <ethanniser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: DSPy (language model framework)
Date: Tue, 02 Jul 2024 18:34:17 +0000
Message-ID: <323924.c2204032298@nixpkgs.nixlore.dev>
In-Reply-To: <323924@nixpkgs.nixlore.dev>
References: <323924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323924#issuecomment-2204032298
X-GitHub-Login: ethanniser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update:

@NobbZ on discord helped me out but it seems theres some upstream problems

> Where is poetry?
> Wait… What is that?
> Which of these is canonical?
> Please ask upstream to fix their pyproject.toml
> As far as I can tell, those lists do not even agree…

> Why do they mention poetry in the README, if the pyproject.toml states that setuptools was used?
> Why do they specify dependencies in setup.py (and a variety of requirements.txts) and in the project.dependencies list and in the tool.poetry.dependencies list?
> Why do those lists even disagree?

ive created stanfordnlp/dspy#1234

```nix
{ lib
, buildPythonPackage
, fetchPypi
, setuptools
, wheel
, backoff
, datasets
, jinja2
, joblib
, openai
, optuna
, pandas
, pydantic
, regex
, requests
, rich
, structlog
, tqdm
, ujson
, boto3
, chromadb
, autodoc-pydantic
, docutils
, furo
, m2r2
, myst-nb
, myst-parser
, sphinx
, sphinx-autobuild
, sphinx-automodapi
, sphinx-reredirects
, sphinx-rtd-theme
, pyepsilla
, fastembed
, marqo
, pymilvus
, pinecone-client
, pgvector
, psycopg2
, qdrant-client
, weaviate-client
}:

buildPythonPackage rec {
  pname = "dspy";
  version = "2.4.10";
  pyproject = true;

  src = fetchPypi {
    pname = "dspy-ai";
    inherit version;
    hash = "sha256-lAGfHQ8M2iKvHZ1xcil/yAAqhZoPCqUb68gR9N0fDxQ=";
  };

  nativeBuildInputs = [
    setuptools
    wheel
  ];

  propagatedBuildInputs = [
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

  passthru.optional-dependencies = {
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

  pythonImportsCheck = [ "dspy_ai" ];

  meta = with lib; {
    description = "The framework for programming—not prompting—foundation models";
    downloadPage = "https://github.com/stanfordnlp/dspy";
    homepage = "https://dspy-docs.vercel.app/";
    license = licenses.mit;
  };
}
```
