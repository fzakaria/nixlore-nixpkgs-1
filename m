From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Sun, 23 Jun 2024 01:40:04 +0000
Message-ID: <321851.rc1649834166@nixpkgs.nixlore.dev>
In-Reply-To: <321851.patch.dce34fd38b6c@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev> <321851.patch.dce34fd38b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#discussion_r1649834166
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36922,11 +36922,9 @@ with pkgs;
> [...]
>  
> -  prismlauncher-unwrapped = kdePackages.callPackage ../games/prismlauncher {
> -    inherit (darwin.apple_sdk.frameworks) Cocoa;
> -  };
> +  prismlauncher-unwrapped = kdePackages.callPackage ../by-name/pr/prismlauncher-unwrapped/package.nix { };
>  
> -  prismlauncher = kdePackages.callPackage ../games/prismlauncher/wrapper.nix { };
> +  prismlauncher = kdePackages.callPackage ../by-name/pr/prismlauncher/package.nix { };

by-name hierarchy does not work with customized callPackage.

This issue was revisited many times before:

https://github.com/NixOS/nixpkgs/pull/305509#issuecomment-2099663683
