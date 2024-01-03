From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mandoc: misc fixes and improvements
Date: Wed, 03 Jan 2024 23:44:59 +0000
Message-ID: <276527.rc1441100910@nixpkgs.nixlore.dev>
In-Reply-To: <276527.rc1440707010@nixpkgs.nixlore.dev>
References: <276527@nixpkgs.nixlore.dev> <276527.rc1440707010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276527#discussion_r1441100910
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -41,6 +44,25 @@ in
>          '';
>        };
>  
> +      cachePath = lib.mkOption {
> +        type = with lib.types; listOf str;
> +        default = cfg.manPath;
> +        defaultText = lib.literalExpression "config.documentation.man.mandoc.manPath";

We can't. We are generating mandoc.db when building /run/current-system. This is required because mandoc will only search for it in the same path of manpages.
