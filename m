From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Sat, 13 Jul 2024 23:31:54 +0000
Message-ID: <326430.rc1676973306@nixpkgs.nixlore.dev>
In-Reply-To: <326430.patch.e6d45588ad82@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.patch.e6d45588ad82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1676973306
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/cabalSdist/default.nix b/pkgs/test/haskell/cabalSdist/default.nix
> @@ -1,7 +1,18 @@
> [...]
> +      ./local/CHANGELOG.md
> +      ./local/local.cabal
> +    ];
> +  };
> +  # This prevents the source from depending on the formatting of the ./local/generated.nix file
> +  localRaw = haskell.lib.compose.overrideSrc {
> +    inherit src;
> +  } (haskellPackages.callPackage ./local/generated.nix {});

Having the `src = ./.` line in `local/generated.nix` is not needed now, right? It can be the same as the `src` above?
