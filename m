From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pyside6: allow optional dependencies for darwin
Date: Sun, 28 Jul 2024 23:27:46 +0000
Message-ID: <329238.rc1694358384@nixpkgs.nixlore.dev>
In-Reply-To: <329238.patch.c40ce90d28e6@nixpkgs.nixlore.dev>
References: <329238@nixpkgs.nixlore.dev> <329238.patch.c40ce90d28e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329238#discussion_r1694358384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -15,52 +58,55 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # "Couldn't find libclang.dylib You will likely need to add it manually to PATH to ensure the build succeeds."
> +  env = lib.optionalAttrs stdenv.isDarwin { LLVM_INSTALL_DIR = "${llvmPackages.libclang.lib}/lib"; };
>  
>    nativeBuildInputs = [
>      cmake
>      ninja
>      python
> +    python.pkgs.pythonImportsCheckHook

```suggestion
    pythonImportsCheckHook
```
