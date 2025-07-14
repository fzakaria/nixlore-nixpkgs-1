From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: enable NUMA in rts if supported
Date: Mon, 14 Jul 2025 11:01:34 +0000
Message-ID: <425052.rc2204583994@nixpkgs.nixlore.dev>
In-Reply-To: <425052.rc2204561937@nixpkgs.nixlore.dev>
References: <425052@nixpkgs.nixlore.dev> <425052.rc2204561937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425052#discussion_r2204583994
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -69,6 +69,11 @@ in
>        || (stdenv.hostPlatform != stdenv.targetPlatform)
>      ),
>  
> +  # Enable NUMA support in RTS
> +  enableNuma ? lib.meta.availableOn stdenv.hostPlatform numactl
> +               && lib.meta.availableOn stdenv.targetPlatform numactl,

The stage2 compiler is linked against numa, yes, because it uses the same rts as applications that would be built by is. (I.e. all packages are stage2 including the compiler, there is never a stage3 rts that is built by the stage2 compiler.)
