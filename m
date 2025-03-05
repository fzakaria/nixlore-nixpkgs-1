From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Wed, 05 Mar 2025 13:36:23 +0000
Message-ID: <383499.rc1981407348@nixpkgs.nixlore.dev>
In-Reply-To: <383499.rc1981369361@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev> <383499.rc1981369361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#discussion_r1981407348
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -334,24 +369,20 @@ in
> [...]
> -        isSystemUser = true;
> -      };
> -    };
>  
> -    users.groups = lib.mkIf (cfg.group == "cloudflared") {
> -      cloudflared = { };
> -    };
> +        environment.TUNNEL_ORIGIN_CERT = lib.mkIf (certFile != null) ''%d/cert.pem'';

Cool. Totally not confusing with any other `%d` format specifier :)
