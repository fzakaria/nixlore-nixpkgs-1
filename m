From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: init at 1.1.0
Date: Tue, 09 Jan 2024 17:35:15 +0000
Message-ID: <275531.rc1446406105@nixpkgs.nixlore.dev>
In-Reply-To: <275531.patch.aed25dc7da77@nixpkgs.nixlore.dev>
References: <275531@nixpkgs.nixlore.dev> <275531.patch.aed25dc7da77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275531#discussion_r1446406105
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bloodhound-py/default.nix b/pkgs/development/python-modules/bloodhound-py/default.nix
> @@ -2,15 +2,14 @@
> [...]
>    src = fetchPypi {
>      inherit version;
>      pname = "bloodhound";
> -    hash = "sha256-SRP74I5euKJErnSkm6OSdAwznv/ZQeEtNG4XofnIEec=";
> +    hash = "sha256-BryByUo9FCSrrJgXoXoVPBjpmh32I0xRoeKBsYj8nSE=";
>    };
>  
>    propagatedBuildInputs = with python3.pkgs; [

After moving this into `python-modules` you need to consume the python dependencies through function arguments. As it stands, this package is now pinned to python3(11).

```
❯ nix-build -A python310Packages.bloodhound-py
error:
       … in the condition of the assert statement

         at /home/hexa/git/nixos/master/lib/customisation.nix:267:17:

          266|     in commonAttrs // {
          267|       drvPath = assert condition; drv.drvPath;
             |                 ^
          268|       outPath = assert condition; drv.outPath;

       … in the right operand of the OR (||) operator

         at /home/hexa/git/nixos/master/pkgs/development/interpreters/python/passthrufun.nix:28:45:

           27|         if lib.isDerivation value then
           28|           lib.extendDerivation (valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.") {} value
             |                                             ^
           29|         else

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: bloodhound-py should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
