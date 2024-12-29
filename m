From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nglview for python312
Date: Sun, 29 Dec 2024 14:53:30 +0000
Message-ID: <369141.c2564748701@nixpkgs.nixlore.dev>
In-Reply-To: <369141@nixpkgs.nixlore.dev>
References: <369141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369141#issuecomment-2564748701
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the file again. With version 3.1.4 it looks like this:
```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  nodejs,
  notebook,
  ipywidgets,
  ipykernel,
  numpy,
  runCommand,
  jupyter-packaging,
  jupyter_core,
  notebook-shim,
  setuptools-scm,
}:

let
  nodeModules = runCommand "nglview-node-modules" { } ''
    mkdir -p $out/node_modules/@jupyter-widgets/base
    cat > $out/node_modules/@jupyter-widgets/base/package.json <<EOF
    {
      "name": "@jupyter-widgets/base",
      "version": "4.1.1",
      "main": "lib/index.js"
    }
    EOF
  '';
in
buildPythonPackage rec {
  pname = "nglview";
  version = "3.1.4";

  src = fetchFromGitHub {
    owner = "arose";
    repo = "nglview";
    rev = "v${version}";
    sha256 = "QY7rn6q67noWeoLn0RU2Sn5SeJON+Br/j+aNMlK1PDo=";
  };

  nativeBuildInputs = [
    nodejs
    jupyter-packaging
    jupyter_core
    notebook-shim
    setuptools-scm # Add this line
  ];

  propagatedBuildInputs = [
    notebook
    ipywidgets
    ipykernel
    numpy
  ];

  preBuild = ''
    export HOME=$TMPDIR
    cd js
    cp -r ${nodeModules}/node_modules .
    cd ..
  '';

  postInstall = ''
    mkdir -p $out/share/jupyter/nbextensions
    cp -r nglview/static $out/share/jupyter/nbextensions/nglview-js-widgets
  '';

  meta = with lib; {
    description = "IPython/Jupyter widget to interactively view molecular structures and trajectories";
    homepage = "https://github.com/arose/nglview";
    license = licenses.mit;
    maintainers = [
      "Hai Nguyen"
      "David A Case"
      "Alexander S Rose"
    ];
  };
}
```
