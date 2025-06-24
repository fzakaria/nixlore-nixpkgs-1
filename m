From: "ironhak" <ironhak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: pter
Date: Tue, 24 Jun 2025 11:35:00 +0000
Message-ID: <419502.c2999978997@nixpkgs.nixlore.dev>
In-Reply-To: <419502@nixpkgs.nixlore.dev>
References: <419502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419502#issuecomment-2999978997
X-GitHub-Login: ironhak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a patch you can apply to nixpkgs. If you're willing to maintain it, you can take these changes and make a PR for it.
> 
> I generated most of this code using `nix-init`
> 
> There are two python packages that were depended on by pter, but not yet packaged, so I also had to create derivations for those
> 
> And I added a withQt flag for `pter` to enable the QT-based GUI support.
> 
> diff --git a/pkgs/by-name/pt/pter/package.nix b/pkgs/by-name/pt/pter/package.nix
> new file mode 100644
> index 000000000000..fe60181d960b
> --- /dev/null
> +++ b/pkgs/by-name/pt/pter/package.nix
> @@ -0,0 +1,66 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitea,
> +
> +  withQt ? false,
> +  qt5,
> +}:
> +
> +let
> +  inherit (python3Packages)
> +    buildPythonApplication
> +    docutils
> +    setuptools
> +    cursedspace
> +    pytodotxt
> +    pyqt5
> +    ;
> +in
> +buildPythonApplication rec {
> +  pname = "pter";
> +  version = "3.20.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "vonshednob";
> +    repo = "pter";
> +    tag = "v${version}";
> +    hash = "sha256-1TJ3MembAMB3sewlZE0G8vI8HFrSjEIdIKq5J51P40g=";
> +  };
> +
> +  nativeBuildInputs = lib.optionals withQt [
> +    qt5.wrapQtAppsHook
> +  ];
> +
> +  build-system = [
> +    docutils
> +    setuptools
> +  ];
> +
> +  dependencies =
> +    [
> +      cursedspace
> +      pytodotxt
> +    ]
> +    ++ lib.optionals withQt [
> +      pyqt5
> +    ];
> +
> +  pythonImportsCheck = [
> +    "pter"
> +  ];
> +
> +  preFixup = lib.optionalString withQt ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';
> +
> +  meta = {
> +    description = "Manage your todo.txt in a commandline user interface (TUI)";
> +    homepage = "https://vonshednob.cc/pter/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];
> +    mainProgram = "pter";
> +  };
> +}
> diff --git a/pkgs/development/python-modules/cursedspace/default.nix b/pkgs/development/python-modules/cursedspace/default.nix
> new file mode 100644
> index 000000000000..43fcbef416b5
> --- /dev/null
> +++ b/pkgs/development/python-modules/cursedspace/default.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitea,
> +  docutils,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cursedspace";
> +  version = "1.5.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "vonshednob";
> +    repo = "cursedspace";
> +    tag = "v${version}";
> +    hash = "sha256-aqjVdjijfrmjeNsjHyYuWIbX9v65bGbQMcK0NahYKpc=";
> +  };
> +
> +  build-system = [
> +    docutils
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [
> +    "cursedspace"
> +  ];
> +
> +  meta = {
> +    description = "Python library/framework for TUI application on the basis of the curses package";
> +    homepage = "https://codeberg.org/vonshednob/cursedspace";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];
> +  };
> +}
> diff --git a/pkgs/development/python-modules/pytodotxt/default.nix b/pkgs/development/python-modules/pytodotxt/default.nix
> new file mode 100644
> index 000000000000..39026305847b
> --- /dev/null
> +++ b/pkgs/development/python-modules/pytodotxt/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitea,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pytodotxt";
> +  version = "3.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "vonshednob";
> +    repo = "pytodotxt";
> +    tag = "v${version}";
> +    hash = "sha256-f85PgMIMoR/HPPqTdwjymF1mE19pWaPMtSJNQ8UfvP0=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pytodotxt"
> +  ];
> +
> +  meta = {
> +    description = "Python library to access todo.txt-like task lists";
> +    homepage = "https://codeberg.org/vonshednob/pytodotxt";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];
> +  };
> +}
> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> index e2c95f778198..2e87214b3e46 100644
> --- a/pkgs/top-level/python-packages.nix
> +++ b/pkgs/top-level/python-packages.nix
> @@ -3108,6 +3108,8 @@ self: super: with self; {
>  
>    curlify = callPackage ../development/python-modules/curlify { };
>  
> +  cursedspace = callPackage ../development/python-modules/cursedspace { };
> +
>    curtsies = callPackage ../development/python-modules/curtsies { };
>  
>    curvefitgui = callPackage ../development/python-modules/curvefitgui { };
> @@ -14711,6 +14713,8 @@ self: super: with self; {
>  
>    pytmx = callPackage ../development/python-modules/pytmx { };
>  
> +  pytodotxt = callPackage ../development/python-modules/pytodotxt { };
> +
>    pytomlpp = callPackage ../development/python-modules/pytomlpp { };
>  
>    pytomorrowio = callPackage ../development/python-modules/pytomorrowio { };

Thank you very much for your help, unfortunately my experience with packaging is completely zero...
