From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Thu, 20 Jun 2024 14:28:31 +0000
Message-ID: <320836.rc1647681047@nixpkgs.nixlore.dev>
In-Reply-To: <320836.rc1647640482@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev> <320836.rc1647640482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#discussion_r1647681047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/bluemap.nix b/nixos/modules/services/web-servers/bluemap.nix
> @@ -70,9 +70,8 @@ in {
>      };
>  
>      host = mkOption {
> -      type = lib.types.str;
> -      default = "bluemap.${config.networking.domain}";
> -      defaultText = lib.literalExpression "bluemap.\${config.networking.domain}";
> +      type = lib.types.nullOr lib.types.str;
> +      default = null;

Yeah, good point. If null is not valid anyway, we should not allow in the type.
