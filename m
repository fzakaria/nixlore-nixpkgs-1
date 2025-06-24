From: "ironhak" <ironhak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: pter
Date: Tue, 24 Jun 2025 12:38:26 +0000
Message-ID: <419502.c3000278890@nixpkgs.nixlore.dev>
In-Reply-To: <419502@nixpkgs.nixlore.dev>
References: <419502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419502#issuecomment-3000278890
X-GitHub-Login: ironhak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a `shell.nix` file you can use, then.
>
> let
>   pkgs = import <nixpkgs> { };
>
>   cursedspace = pkgs.python3Packages.callPackage (
>     {
>       lib,
>       buildPythonPackage,
>       fetchFromGitea,
>       docutils,
>       setuptools,
>     }:
>
>     buildPythonPackage rec {
>       pname = "cursedspace";
>       version = "1.5.2";
>       pyproject = true;
>
>       src = fetchFromGitea {
>         domain = "codeberg.org";
>         owner = "vonshednob";
>         repo = "cursedspace";
>         tag = "v${version}";
>         hash = "sha256-aqjVdjijfrmjeNsjHyYuWIbX9v65bGbQMcK0NahYKpc=";
>       };
>
>       build-system = [
>         docutils
>         setuptools
>       ];
>
>       pythonImportsCheck = [
>         "cursedspace"
>       ];
>
>       meta = {
>         description = "Python library/framework for TUI application on the basis of the curses package";
>         homepage = "https://codeberg.org/vonshednob/cursedspace";
>         license = lib.licenses.mit;
>         maintainers = with lib.maintainers; [ ];
>       };
>     }
>   ) { };
>
>   pytodotxt = pkgs.python3Packages.callPackage (
>     {
>       lib,
>       buildPythonPackage,
>       fetchFromGitea,
>       setuptools,
>     }:
>
>     buildPythonPackage rec {
>       pname = "pytodotxt";
>       version = "3.0.0";
>       pyproject = true;
>
>       src = fetchFromGitea {
>         domain = "codeberg.org";
>         owner = "vonshednob";
>         repo = "pytodotxt";
>         tag = "v${version}";
>         hash = "sha256-f85PgMIMoR/HPPqTdwjymF1mE19pWaPMtSJNQ8UfvP0=";
>       };
>
>       build-system = [
>         setuptools
>       ];
>
>       pythonImportsCheck = [
>         "pytodotxt"
>       ];
>
>       meta = {
>         description = "Python library to access todo.txt-like task lists";
>         homepage = "https://codeberg.org/vonshednob/pytodotxt";
>         license = lib.licenses.mit;
>         maintainers = with lib.maintainers; [ ];
>       };
>     }
>   ) { };
>
>   pter = pkgs.callPackage (
>     {
>       lib,
>       python3Packages,
>       fetchFromGitea,
>
>       withQt ? false,
>       qt5,
>     }:
>
>     let
>       inherit (python3Packages)
>         buildPythonApplication
>         docutils
>         setuptools
>         pyqt5
>         ;
>     in
>     buildPythonApplication rec {
>       pname = "pter";
>       version = "3.20.1";
>       pyproject = true;
>
>       src = fetchFromGitea {
>         domain = "codeberg.org";
>         owner = "vonshednob";
>         repo = "pter";
>         tag = "v${version}";
>         hash = "sha256-1TJ3MembAMB3sewlZE0G8vI8HFrSjEIdIKq5J51P40g=";
>       };
>
>       nativeBuildInputs = lib.optionals withQt [
>         qt5.wrapQtAppsHook
>       ];
>
>       build-system = [
>         docutils
>         setuptools
>       ];
>
>       dependencies =
>         [
>           cursedspace
>           pytodotxt
>         ]
>         ++ lib.optionals withQt [
>           pyqt5
>         ];
>
>       pythonImportsCheck = [
>         "pter"
>       ];
>
>       preFixup = lib.optionalString withQt ''
>         makeWrapperArgs+=("''${qtWrapperArgs[@]}")
>       '';
>
>       meta = {
>         description = "Manage your todo.txt in a commandline user interface (TUI)";
>         homepage = "https://vonshednob.cc/pter/";
>         license = lib.licenses.mit;
>         maintainers = with lib.maintainers; [ ];
>         mainProgram = "pter";
>       };
>     }
>   ) { };
> in
>
> pkgs.mkShell {
>   packages = [
>     pter
>   ];
> }
>
> Though I see someone has already opened a PR.

On this one tough the command `qpter` does not work, it returns `PyQt5 is not installed or could otherwise not be imported: No module named 'PyQt5'`. Mine is working
