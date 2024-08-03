From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix building with llvm
Date: Sat, 03 Aug 2024 02:16:33 +0000
Message-ID: <330785.rc1702434918@nixpkgs.nixlore.dev>
In-Reply-To: <330785.rc1694860030@nixpkgs.nixlore.dev>
References: <330785@nixpkgs.nixlore.dev> <330785.rc1694860030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330785#discussion_r1702434918
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -176,6 +181,8 @@ in stdenv.mkDerivation {
>    # Needed to discover llvm-config for cross
>    preConfigure = ''
>      PATH=${llvmPackages.libllvm.dev}/bin:$PATH
> +  '' + lib.optionalString (stdenv.targetPlatform.useLLVM or false) ''
> +    export PKG_CONFIG_PATH_FOR_BUILD="${glslang}/lib/pkgconfig:$PKG_CONFIG_PATH_FOR_BUILD"

Why would it be trying to use `buildPackages.glslang`? `glslang` is in `buildInputs` and `strictDeps = true;`; it should be built from host to target which corresponds with the regular `pkgs`.
