From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 20:26:41 +0000
Message-ID: <367433.rc1924323556@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1895052681@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1895052681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1924323556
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

@SuperSandro2000 

> Just restarting nextcloud-notify_push_setup won't do anything

`RestartMode=direct` is what you probably need here in combination with `requires`. Then, the dependant units never reach the failed state and get restarted along with the setup unit. That's what I have for essentially all setup units that depend on an external DB server (and thus the first invocation wiill probably fail).

> What do we do if that doesn't work?

If what doesn't work?

> I can't support systemds complicated credentials options.

Your remark is legit, yet solvable.
I fail to see how this is related to the credential feature of systemd.
