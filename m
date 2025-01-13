From: "shofel" <shofel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xray: pass the settings file with systemd loadCredential
Date: Mon, 13 Jan 2025 10:10:10 +0000
Message-ID: <368763.rc1912948715@nixpkgs.nixlore.dev>
In-Reply-To: <368763.rc1899467788@nixpkgs.nixlore.dev>
References: <368763@nixpkgs.nixlore.dev> <368763.rc1899467788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368763#discussion_r1912948715
X-GitHub-Login: shofel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -80,9 +80,13 @@ with lib;
>        description = "xray Daemon";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        cd $CREDENTIALS_DIRECTORY
> +        exec "${cfg.package}/bin/xray" -config config.json

Thanks for pointing it out
