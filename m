From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nglview: init at 3.1.4
Date: Wed, 19 Mar 2025 08:01:57 +0000
Message-ID: <370257.c2735651937@nixpkgs.nixlore.dev>
In-Reply-To: <370257@nixpkgs.nixlore.dev>
References: <370257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370257#issuecomment-2735651937
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please update package as below.
>
>     * `pytestCheckHook` to run unit tests
>
>     * `meta.changelog`, `disabled = pythonOlder`, `pyproject = true;` as best practice
>
>
> And make sure to follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
>
> ```nix
> {
>   lib,
>   buildPythonPackage,
>   pythonOlder,
>   fetchFromGitHub,
>   nodejs,
>   notebook,
>   ipywidgets,
>   ipykernel,
>   numpy,
>   runCommand,
>   jupyter-packaging,
>   jupyter-core,
>   notebook-shim,
>   setuptools-scm,
>   writableTmpDirAsHomeHook,
>   pytestCheckHook,
>   mock,
>   pillow,
>   ase,
> }:
> let
>   nodeModules = runCommand "nglview-node-modules" { } ''
>     mkdir -p $out/node_modules/@jupyter-widgets/base
>     cat > $out/node_modules/@jupyter-widgets/base/package.json <<EOF
>     {
>       "name": "@jupyter-widgets/base",
>       "version": "4.1.1",
>       "main": "lib/index.js"
>     }
>     EOF
>   '';
> in
> buildPythonPackage rec {
>   pname = "nglview";
>   version = "3.1.4";
>   pyproject = true;
> 
>   disabled = pythonOlder "3.7";
> 
>   src = fetchFromGitHub {
>     owner = "nglviewer";
>     repo = "nglview";
>     tag = "v${version}";
>     hash = "sha256-QY7rn6q67noWeoLn0RU2Sn5SeJON+Br/j+aNMlK1PDo=";
>   };
> 
>   build-system = [
>     nodejs
>     jupyter-packaging
>     jupyter-core
>     notebook-shim
>     setuptools-scm
>     writableTmpDirAsHomeHook
>   ];
> 
>   dependencies = [
>     notebook
>     ipywidgets
>     ipykernel
>     numpy
>   ];
> 
>   preBuild = ''
>     cd js
>     cp -r ${nodeModules}/node_modules .
>     cd ..
>   '';
> 
>   pythonImportsCheck = [ "nglview" ];
> 
>   nativeCheckInputs = [
>     pytestCheckHook
>     mock
>     pillow
>     ase
>   ];
> 
>   disabledTests = [
>     # requires parmed
>     "test_show_schrodinger"
>     # requires older moviepy
>     "test_movie_maker"
>   ];
> 
>   postInstall = ''
>     mkdir -p $out/share/jupyter/nbextensions
>     cp -r nglview/static $out/share/jupyter/nbextensions/nglview-js-widgets
>   '';
> 
>   meta = {
>     description = "IPython/Jupyter widget to interactively view molecular structures and trajectories";
>     homepage = "https://github.com/nglviewer/nglview";
>     changelog = "https://github.com/nglviewer/nglview/releases/tag/v${version}";
>     license = lib.licenses.mit;
>     maintainers = with lib.maintainers; [ guelakais ];
>   };
> }
> ```
done
