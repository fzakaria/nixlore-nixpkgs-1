From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Mon, 24 Mar 2025 18:21:49 +0000
Message-ID: <391402.rc2010714310@nixpkgs.nixlore.dev>
In-Reply-To: <391402.patch.89940769e359@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.patch.89940769e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2010714310
X-GitHub-Login: lf-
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

maybe should be called lix-src, nix-eval-jobs-src so the identifiers don't get confusing esp when recursive stuff like `let` is involved.
