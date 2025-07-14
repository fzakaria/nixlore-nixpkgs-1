From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: enable NUMA in rts if supported
Date: Mon, 14 Jul 2025 10:52:09 +0000
Message-ID: <425052.rc2204561937@nixpkgs.nixlore.dev>
In-Reply-To: <425052.patch.b7b0d102caff@nixpkgs.nixlore.dev>
References: <425052@nixpkgs.nixlore.dev> <425052.patch.b7b0d102caff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425052#discussion_r2204561937
X-GitHub-Login: wolfgangwalther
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

For my understanding, why do we need to check both host and target platform?

I would expect target platform to be enough, because the final program will run on that platform.

Is that because we will automatically enable numa for the RTS *of the stage2 compiler itself* as well? Aka the flag is not fine-grained enough to only do it on the target?
