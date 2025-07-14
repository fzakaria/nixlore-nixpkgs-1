From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: enable NUMA in rts if supported
Date: Mon, 14 Jul 2025 11:14:36 +0000
Message-ID: <425052.rc2204633767@nixpkgs.nixlore.dev>
In-Reply-To: <425052.rc2204561937@nixpkgs.nixlore.dev>
References: <425052@nixpkgs.nixlore.dev> <425052.rc2204561937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425052#discussion_r2204633767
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

Just putting my thoughts out loud:

Cross always means "build == host != target" for us, right? Aka we can't cross-compile GHC, but only build a compiler for the current platform that compiles to a different target.

As such:
- If host == target, aka no cross, a single check for targetPlatform would be enough.
- if host != target, aka cross, the RTS is surely not the same for the compiler and the final program - thus... it comes down to when the flag we pass to configure kicks in. Will it actually compile the Stage1 RTS with the same flag or not?

And that's what you're checking right now, I think.

(if this flag actually applies to stage1, too, that would be kind of annoying, because it would then be impossible to compile from a platform without numa support to a platfrom with numa support...)

OK, understood.
