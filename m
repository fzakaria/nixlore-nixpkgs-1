From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add --no-config-migrate run argument
Date: Mon, 19 Feb 2024 12:28:12 +0000
Message-ID: <287674.rc1494477163@nixpkgs.nixlore.dev>
In-Reply-To: <287674.patch.63a15ceb02d2@nixpkgs.nixlore.dev>
References: <287674@nixpkgs.nixlore.dev> <287674.patch.63a15ceb02d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287674#discussion_r1494477163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -193,7 +193,7 @@ in
>              Group = "archisteamfarm";
>              WorkingDirectory = cfg.dataDir;
>              Type = "simple";
> -            ExecStart = "${lib.getExe cfg.package} --no-restart --process-required --service --system-required --path ${cfg.dataDir}";
> +            ExecStart = "${lib.getExe cfg.package} --no-config-migrate --no-restart --process-required --service --system-required --path ${cfg.dataDir}";

This must be conditional on the bots being defined in the nixos module. You can run the service without it and then it should migrate the config files.

Also I am not sure how we want to handle config migration for declarative bots. We should at least mention it in the option for it.
