From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.lib.combineInputs: init
Date: Mon, 23 Jun 2025 10:45:59 +0000
Message-ID: <416246.rc2161297462@nixpkgs.nixlore.dev>
In-Reply-To: <416246.patch.223c85919f4c@nixpkgs.nixlore.dev>
References: <416246@nixpkgs.nixlore.dev> <416246.patch.223c85919f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416246#discussion_r2161297462
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -730,4 +730,148 @@ rec {
> [...]
> +      #        { testHaskellDepends = [ tasty hspec ... ];
> +      #          libraryHaskellDepends = [ lens aeson ];
> +      #          benchmarkHaskellDepends = [ criterion ... ];
> +      #          ...
> +      #        }
> +      #        ...
> +      #      ]
> +      cabalDepsForSelected = builtins.map (p: p.getCabalDeps) (builtins.filter (p: p != null) packages);

Theoretically could use lib.pipe, not sure if better.
