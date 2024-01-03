From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mandoc: misc fixes and improvements
Date: Wed, 03 Jan 2024 17:27:39 +0000
Message-ID: <276527.rc1440707010@nixpkgs.nixlore.dev>
In-Reply-To: <276527.patch.ca5ddcf466e3@nixpkgs.nixlore.dev>
References: <276527@nixpkgs.nixlore.dev> <276527.patch.ca5ddcf466e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276527#discussion_r1440707010
X-GitHub-Login: sternenseemann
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

Don't we want the following?

```suggestion
        default = cfg.manPath ++ cfg.settings.manpath;
        defaultText = lib.literalExpression "config.documentation.man.mandoc.manPath ++ config.documentation.man.mandoc.settings.manpath";
```
