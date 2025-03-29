From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: remove llvm build
Date: Sat, 29 Mar 2025 20:17:43 +0000
Message-ID: <391966.rc2019975204@nixpkgs.nixlore.dev>
In-Reply-To: <391966.patch.bf6a2d24fbd1@nixpkgs.nixlore.dev>
References: <391966@nixpkgs.nixlore.dev> <391966.patch.bf6a2d24fbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391966#discussion_r2019975204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
> @@ -92,16 +82,11 @@ stdenv.mkDerivation rec {
> [...]
> -    ''
> -    + lib.optionalString withLLVM ''
> -      substituteInPlace mono/mini/aot-compiler.c --replace "llvm_path = g_strdup (\"\")" "llvm_path = g_strdup (\"${llvm}/bin/\")"
> -    '';
> +  # Patch all the necessary scripts
> +  preBuild = ''
> +    makeFlagsArray=(INSTALL=`type -tp install`)
> +    substituteInPlace mcs/class/corlib/System/Environment.cs --replace /usr/share "$out/share"

```suggestion
    substituteInPlace mcs/class/corlib/System/Environment.cs --replace-fail /usr/share "$out/share"
```
While we are at it.
