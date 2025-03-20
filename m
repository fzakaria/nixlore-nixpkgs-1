From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Thu, 20 Mar 2025 23:13:43 +0000
Message-ID: <309650.rc2006588693@nixpkgs.nixlore.dev>
In-Reply-To: <309650.rc1591551001@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.rc1591551001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r2006588693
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

@sternenseemann this has been fixed/backported for 9.8.3, 9.10.2, 9.12.1: https://gitlab.haskell.org/ghc/ghc/-/issues/24664
I already confirmed it on ghc984 and ghc9121. 
Should we simply re-enable profiling across the board once we have ghc9102 ?
