From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 14 Jan 2025 19:56:32 +0000
Message-ID: <373576.rc1915522584@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1914676525@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1914676525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1915522584
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +36,31 @@ in
>          '';
>        };
>  
> +      settings = lib.mkOption {
> +        inherit (settingsFormat) type;
> +        description = "An attribute set containing Sonarr configuration settings.";
> +        default = { };
> +        example = lib.literalExpression ''

I think the example does not even need to use `literalExpression`, and could just directly be an attrset. If we want to add comments or something, _then_ `literalExpression` would be useful.
