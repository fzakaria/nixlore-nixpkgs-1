From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Sat, 16 Nov 2024 15:52:06 +0000
Message-ID: <353610.rc1845010178@nixpkgs.nixlore.dev>
In-Reply-To: <353610.rc1844995446@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev> <353610.rc1844995446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#discussion_r1845010178
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/runc/default.nix b/pkgs/applications/virtualization/runc/default.nix
> @@ -35,7 +35,7 @@ buildGoModule rec {
>    buildPhase = ''
>      runHook preBuild
>      patchShebangs .
> -    make ${toString makeFlags} runc man
> +    make ${toString makeFlags} runc man SHELL=$(command -v bash)

No?
```nix
nix-repl> :a import <nixpkgs> { crossSystem = "riscv64-linux"; }
Added 22836 variables.

nix-repl> stdenv.shell
"/nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin/bash"

nix-repl> runtimeShell
"/nix/store/b25fb94qjqh7k5q5naiyahk274c1s054-bash-riscv64-unknown-linux-gnu-5.2p32/bin/bash"

nix-repl>
```
Also https://matrix.to/#/#cross-compiling:nixos.org/$MxyTQennHHjUppM46V7HqPsRAsRzngLILbxaNQZ5WXU
