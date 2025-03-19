From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Wed, 19 Mar 2025 23:36:10 +0000
Message-ID: <391402.rc2004477565@nixpkgs.nixlore.dev>
In-Reply-To: <391402.patch.89940769e359@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.patch.89940769e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2004477565
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17497,13 +17497,16 @@ with pkgs;
> [...]
> +  lixPackages = recurseIntoAttrs (callPackage ../tools/package-management/lix {
>      storeDir = config.nix.storeDir or "/nix/store";
>      stateDir = config.nix.stateDir or "/nix/var";
>      inherit (darwin.apple_sdk.frameworks) Security;
>    });
>  
> -  lix = lixVersions.stable;
> +  # Alias for compatibility, can be removed in 25.05.

needs deprecation warning, see aliases.nix (iirc). also is this actually compatible?
