From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Tue, 16 Jul 2024 16:28:47 +0000
Message-ID: <326430.rc1679720887@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1676973306@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1676973306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1679720887
X-GitHub-Login: infinisil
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

Since that's technically a generated file, I think it's cleaner to override the source from here instead
