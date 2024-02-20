From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add --no-config-migrate run argument
Date: Tue, 20 Feb 2024 03:40:05 +0000
Message-ID: <287674.rc1495208536@nixpkgs.nixlore.dev>
In-Reply-To: <287674.rc1494477163@nixpkgs.nixlore.dev>
References: <287674@nixpkgs.nixlore.dev> <287674.rc1494477163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287674#discussion_r1495208536
X-GitHub-Login: LRFLEW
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

> This must be conditional on the bots being defined in the nixos module. You can run the service without it and then it should migrate the config files.

Honestly, I didn't even think that defining non-declarative bots was supported for this service. Either way, `ASF.json` is always defined declaratively, and `--no-config-migrate` also affects that. Even if the user used non-declarative bot configs, the issue of ASF migrating Nix-generated files is still an issue.

As far as I'm aware, ASF doesn't provide a means of enabling/disabling migration on a per-file basis, so this is an all-or-nothing option (unless someone wants to make a PR to ASF directly for that feature), so the only way to fix migration of Nix-generated files is to disable migration entirely.

> Also I am not sure how we want to handle config migration for declarative bots. We should at least mention it in the option for it.

I'm not sure *why* making it optional is warranted. "Not overwriting Nix-generated files" seems to be a de-facto requirement based on various comments I've seen in various packages and services, so I don't see why it should be optional here.

Also, "migration" really doesn't seem to affect much in terms of ASF's functionality. The main thing it seems to do is remove entries that assign a property to its default value (eg. if I define `"Enabled": false,`, migration will remove that entry since bots are disabled by default), which doesn't provide much benefit to the user. I'm not sure leaving it disabled by default will be a significant problem for any users.
