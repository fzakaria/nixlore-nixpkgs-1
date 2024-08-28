From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 28 Aug 2024 09:54:30 +0000
Message-ID: <331011.rc1734364679@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1734364679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24647,26 +24647,21 @@ with pkgs;
> [...]
> +  inherit (rec {
> +    zigPackages = recurseIntoAttrs (callPackage ../development/compilers/zig {});
> +
> +    zig_0_9 = zigPackages."0.9";
> +    zig_0_10 = zigPackages."0.10";
> +    zig_0_11 = zigPackages."0.11";
> +    zig_0_12 = zigPackages."0.12";
> +    zig_0_13 = zigPackages."0.13";

We should move this inside the file being imported here
