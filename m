From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nextcloud-notify=5Fpush:_delay_restart_an?= =?utf-8?q?d_add_same_dependences_f=E2=80=A6?=
Date: Thu, 03 Jul 2025 09:09:44 +0000
Message-ID: <421552.rc2182270399@nixpkgs.nixlore.dev>
In-Reply-To: <421552.patch.d8ada6c1d699@nixpkgs.nixlore.dev>
References: <421552@nixpkgs.nixlore.dev> <421552.patch.d8ada6c1d699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421552#discussion_r2182270399
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -150,6 +151,7 @@ in
>            LoadCredential = config.systemd.services.nextcloud-cron.serviceConfig.LoadCredential;
>            RestartMode = "direct";
>            Restart = "on-failure";
> +          RestartSec = "5s";

This requires adapting StartLimitIntervalSec/StartLimitBurst (see `systemd.unit(5)`).

Right now, nextcloud-notify_push will infinitely try to restart. In my experience, monitoring systems (such as prometheus+node-exporter+respecitve alerts) are very bad at detecting that units are in this state which makes it impossible to get notified if something else is broken.

I think giving it a minute at most is OK. If people have a very slow setup, they can adapt these settings themselves (thankfully, we have a module system that's pretty good at that ;) )
