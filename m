From: "JustArchi" <JustArchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add --no-config-migrate run argument
Date: Mon, 23 Feb 2026 08:16:12 +0000
Message-ID: <287674.rc2839553150@nixpkgs.nixlore.dev>
In-Reply-To: <287674.rc1494477163@nixpkgs.nixlore.dev>
References: <287674@nixpkgs.nixlore.dev> <287674.rc1494477163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287674#discussion_r2839553150
X-GitHub-Login: JustArchi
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

As of `IPC.config`, no, that's out of the question since it's the model we do not own ourselves, merely support for parsing, so this is completely read-only from ASF standpoint, although we still support config-watch for it, such as IPC reload upon edit (by you).
