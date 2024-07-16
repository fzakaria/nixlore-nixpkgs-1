From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Tue, 16 Jul 2024 17:46:01 +0000
Message-ID: <326430.rc1679815797@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1676973306@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1676973306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1679815797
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

I'm pretty sure it was generated using `cabal2nix`, e.g. check see [here](https://github.com/NixOS/cabal2nix/blob/92c93710247e6a4a827515caee778f8c8b3b24ea/cabal2nix/README.md?plain=1#L44-L56), but I guess that's not very relevant at this point anyways
