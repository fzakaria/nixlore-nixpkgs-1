From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 29 Dec 2024 17:05:54 +0000
Message-ID: <367433.rc1899165078@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1895052681@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1895052681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1899165078
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -78,60 +78,73 @@ in
> [...]
> +        serviceConfig = {
> +          Type = "oneshot";
> +          User = "nextcloud";
> +          Group = "nextcloud";
> +          ExecStart = "${lib.getExe cfgN.occ} notify_push:setup ${cfg.nextcloudUrl}/push";
> +          LoadCredential = config.systemd.services.nextcloud-cron.serviceConfig.LoadCredential;
> +        };
>        };

> This will definitely not work. notify_push:setup verifies if the configuration is correct and checks if the domain and trusted proxy settings are correct

@SuperSandro2000 I think @networkException is right here and I fail to understand what'll break exactly either.
Please elaborate.
