From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 05 Jan 2025 12:25:48 +0000
Message-ID: <369283.rc1903260538@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1903194316@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1903194316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1903260538
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15553,6 +15553,12 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  buildTypstPackage = callPackage ../build-support/build-typst-package.nix {};
> +
> +  typstPackages = callPackage ./typst-packages.nix {
> +    callPackage = lib.callPackageWith (pkgs // { inherit buildTypstPackage; });
> +  };

Then I suppose we don't need it? `typst-packages.nix` is an expression defined in the top-level and itself is not a discoverable "package" (as it does not follow the naming convention <package-name/package.nix>). Alternatively we could rename it to a different path but I leave it here because all other *-packages.nix are defined in the same directory.

Also I was previously wondering how `pkgs/by-name` is discovered and joined to the `pkgs` set, and I guess this is it
