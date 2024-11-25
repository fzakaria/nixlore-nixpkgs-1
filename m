From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Mon, 25 Nov 2024 21:09:05 +0000
Message-ID: <312995.rc1857348662@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.602605237b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1857348662
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  config,
> +  lib,
> +  fetchFromGitHub,
> +  zlib,
> +  stdenv,
> +}:
> +stdenv.mkDerivation {

Please override to use gccStdenv on Darwin. (Or patch it to use clang)
```
Running phase: buildPhase
cc -c -g -Wall -O2    rle.c -o rle.o
build flags: SHELL=/nix/store/fhngvmgagwwxhak8nzrx5vqbg4g4qiac-bash-5.2p37/bin/bash
gcc -c -g -Wall -O2 -Wno-unused-function    kthread.c -o kthread.o
/nix/store/fhngvmgagwwxhak8nzrx5vqbg4g4qiac-bash-5.2p37/bin/bash: line 1: gcc: command not found
```
