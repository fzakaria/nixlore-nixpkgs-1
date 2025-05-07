From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: dev-2025-01 -> dev-2025-04
Date: Wed, 07 May 2025 23:51:34 +0000
Message-ID: <404919.rc2078673255@nixpkgs.nixlore.dev>
In-Reply-To: <404919.rc2078662582@nixpkgs.nixlore.dev>
References: <404919@nixpkgs.nixlore.dev> <404919.rc2078662582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404919#discussion_r2078673255
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -1,31 +1,35 @@
> [...]
>    patches = [
>      ./darwin-remove-impure-links.patch
>    ];
>  
> -  LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
> +  postPatch = ''
> +    patchShebangs ./build_odin.sh
> +  '';

It was. This is why it is currently broken on `master`:
```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash release
./build_odin.sh release
/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash: line 1: ./build_odin.sh: cannot execute: required file not found
make: *** [Makefile:16: release] Error 127
```
