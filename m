From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Mon, 24 Mar 2025 19:04:47 +0000
Message-ID: <391402.rc2010773789@nixpkgs.nixlore.dev>
In-Reply-To: <391402.rc2010714310@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.rc2010714310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2010773789
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -3,58 +3,81 @@
> [...]
> -    }).overrideAttrs
> -      {
> -        # only a stripped down version is build which takes a lot less resources to build
> -        requiredSystemFeatures = [ ];
> -      };
> +  makeLixScope =
> +    {
> +      lix,

Renamed to `lix-args` and `nix-eval-jobs-args` because they're passed to `callPackage`.
