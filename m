From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Wed, 19 Feb 2025 16:24:26 +0000
Message-ID: <367433.rc1961997272@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1895052681@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1895052681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1961997272
X-GitHub-Login: SuperSandro2000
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

According to https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#RestartMode= `RestartMode=direct` ignores the failure. We don't want to ignore anything. If the occ command fails, things are broken and not working. If that's wrong I don't understand what is going on here.
