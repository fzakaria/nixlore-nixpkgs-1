From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Tue, 07 May 2024 10:35:57 +0000
Message-ID: <309650.rc1592217563@nixpkgs.nixlore.dev>
In-Reply-To: <309650.rc1591551001@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.rc1591551001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1592217563
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    aeson = disableLibraryProfiling super.aeson;
> +    ghcjs-base = disableLibraryProfiling super.ghcjs-base;
> +    ghcjs-dom = disableLibraryProfiling super.ghcjs-dom;
> +    ghcjs-dom-javascript = disableLibraryProfiling super.ghcjs-dom-javascript;
> +    jsaddle = disableLibraryProfiling super.jsaddle;
> +    jsaddle-dom = disableLibraryProfiling super.jsaddle-dom;
> +  })

Looks like it got backported to 9.10.1. 
If applying the patch to 9.8 ends up not being feasible we coul disable profiling for ghc js 9.8 specifically which isn't likely to have much use anyway until the effects of https://gitlab.haskell.org/ghc/ghc/-/issues/24584 bring code size down to acceptable values?
