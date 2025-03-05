From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Wed, 05 Mar 2025 13:29:58 +0000
Message-ID: <383499.rc1981397541@nixpkgs.nixlore.dev>
In-Reply-To: <383499.rc1981369361@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev> <383499.rc1981369361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#discussion_r1981397541
X-GitHub-Login: pta2002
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

Sure, see [here](https://systemd.io/CREDENTIALS/#:~:text=In%20an%20ideal,to%20specific%20credentials.). Systemd environment variables don't allow us to put the `$CREDENTIALS_DIRECTORY` variable in directly, but if we use `%d` then systemd will replace it for us.
