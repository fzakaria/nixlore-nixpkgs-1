From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Remove built-in composable_kernel headers search path
Date: Tue, 20 May 2025 17:41:06 +0000
Message-ID: <406716.rc2098534978@nixpkgs.nixlore.dev>
In-Reply-To: <406716.patch.e1cea2524edb@nixpkgs.nixlore.dev>
References: <406716@nixpkgs.nixlore.dev> <406716.patch.e1cea2524edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406716#discussion_r2098534978
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -323,20 +324,23 @@ buildPythonPackage rec {
> [...]
> +        --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}"
>  
>        # Strangely, this is never set in cmake
>        substituteInPlace cmake/public/LoadHIP.cmake \
>          --replace "set(ROCM_PATH \$ENV{ROCM_PATH})" \
>            "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})"
> +
> +      # Use composable kernel as dependency, rather then built-in third-party

```suggestion
      # Use composable kernel as dependency, rather than built-in third-party
```
