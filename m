From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3.lida
Date: Sun, 19 May 2024 18:21:08 +0000
Message-ID: <289898.c2119320694@nixpkgs.nixlore.dev>
In-Reply-To: <289898@nixpkgs.nixlore.dev>
References: <289898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289898#issuecomment-2119320694
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the dependencies of `lida` called `Kaleido` is hard to package. I tried to write a derivation of `lida` as follows.

`matplotlib-venn`  https://github.com/NixOS/nixpkgs/pull/312947
`llmx` https://github.com/NixOS/nixpkgs/pull/312953

```Nix
{
  lib,
  buildPythonPackage,
  fetchPypi,
  python3,
}:

buildPythonPackage rec {
  pname = "lida";
  version = "0.0.14";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-/az6hS8rNPxb8cDiz9SOyUBi/X48r9prJNFUnx1wPHM=";
  };

  build-system = [ 
    python3.pkgs.setuptools-scm 
    python3.pkgs.setuptools
  ];

  dependencies = with python3.pkgs; [
    pydantic
    uvicorn
    typer
    fastapi
    python-multipart
    scipy
    numpy
    pandas
    matplotlib
    altair
    seaborn
    plotly
    plotnine
    statsmodels
    networkx
    geopandas
    matplotlib-venn
    wordcloud
    llmx
    kaleido
  ];

  meta = with lib; {
    description = "LIDA: Automatic Generation of Visualizations from Data";
    homepage = "https://github.com/microsoft/lida";
    mainProgram = "lida";
    license = licenses.mit;
    maintainers = with maintainers; [  ];
  };
}
```
