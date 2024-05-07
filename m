From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcjs-dom: build on js backend of ghc 9.8
Date: Tue, 07 May 2024 11:09:40 +0000
Message-ID: <309650.rc1592297742@nixpkgs.nixlore.dev>
In-Reply-To: <309650.rc1591551001@nixpkgs.nixlore.dev>
References: <309650@nixpkgs.nixlore.dev> <309650.rc1591551001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309650#discussion_r1592297742
X-GitHub-Login: sternenseemann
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

Seems reasonable. Maybe backporting the patch is too much investment already. 9.10 is around the corner and we probably shouldn't go above and beyond for the dev preview backend necessarily?
