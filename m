From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nglview for python312
Date: Sun, 29 Dec 2024 14:31:42 +0000
Message-ID: <369141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369141
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

Jupyter widget to interactively view molecular structures and trajectories

## Metadata

* homepage URL:  http://nglviewer.org/nglview/latest/
* source URL: https://github.com/nglviewer/nglview
* license: mit,
* platforms:  linux
---

Note for maintainers: Please tag this issue in your PR.

---
The following code has already worked for me:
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
  version = "3.0.3";

  src = fetchFromGitHub {
    owner = "arose";
    repo = "nglview";
    rev = "v${version}";
    sha256 = "tkRz55W+iGKXZKqnAus3DmspS86td3mMuIVHz3pRCoI=";
  };

  nativeBuildInputs = [
    nodejs
    jupyter-packaging
    jupyter_core
    notebook-shim
  ];

  propagatedBuildInputs = [
    notebook
    ipywidgets
    ipykernel
    numpy
  ];

  postPatch = ''
    substituteInPlace versioneer.py \
      --replace "configparser.SafeConfigParser()" "configparser.ConfigParser()" \
      --replace "parser.readfp(f)" "parser.read_file(f)"
  '';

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
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369141
