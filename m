From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 11 Dec 2023 00:30:35 +0000
Message-ID: <270537.rc1421850830@nixpkgs.nixlore.dev>
In-Reply-To: <270537.r1774128806@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.r1774128806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1421850830
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -399,26 +399,18 @@ rec {
> [...]
> -        };
> -
> -      in
> -        builtins.listToAttrs (map toKeyVal haskellPaths);
> +    lib.packagesFromDirectory {
> +      inherit (self) callPackage;
> +      inherit directory;
> +    };

This is a breaking change: This now calls `package.nix` files when before it was `default.nix`. Probably best to leave this as is for now. A future PR could introduce an additional argument like `packagesFromDirectory = { packageFileName ? "package.nix" }`
