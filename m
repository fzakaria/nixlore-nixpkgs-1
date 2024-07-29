From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/top-level/config.nix: nixfmt, declare options
Date: Mon, 29 Jul 2024 03:20:04 +0000
Message-ID: <330753.rc1694465814@nixpkgs.nixlore.dev>
In-Reply-To: <330753.patch.87e58be23bba@nixpkgs.nixlore.dev>
References: <330753@nixpkgs.nixlore.dev> <330753.patch.87e58be23bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330753#discussion_r1694465814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -140,9 +182,26 @@ let
>        feature = "build packages with ROCm support by default";
>      };
>  
> +    packageOverrides = mkOption {
> +      type = types.functionTo types.raw;

Should this be `functionTo (lazyAttrsOf raw)` instead of `functionTo raw`?
