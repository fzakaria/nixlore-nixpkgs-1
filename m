From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add --no-config-migrate run argument
Date: Thu, 22 Feb 2024 22:50:55 +0000
Message-ID: <287674.rc1500033529@nixpkgs.nixlore.dev>
In-Reply-To: <287674.rc1494477163@nixpkgs.nixlore.dev>
References: <287674@nixpkgs.nixlore.dev> <287674.rc1494477163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287674#discussion_r1500033529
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

> Honestly, I didn't even think that defining non-declarative bots was supported for this service.

Why shouldn't it be? When creating them via the web ui, it just works and since some settings are a bit cryptic, I think we should continue to support this.

> Even if the user used non-declarative bot configs, the issue of ASF migrating Nix-generated files is still an issue.

Is it? I am running that setup for a long time and never encountered any issues with it.

> As far as I'm aware, ASF doesn't provide a means of enabling/disabling migration on a per-file basis, so this is an all-or-nothing option (unless someone wants to make a PR to ASF directly for that feature), so the only way to fix migration of Nix-generated files is to disable migration entirely.

Don't make it complicated. ASF.json is not readonly to susbtitute the secret, so this is only an issue for declarative bots.

> I'm not sure _why_ making it optional is warranted. "Not overwriting Nix-generated files" seems to be a de-facto requirement based on various comments I've seen in various packages and services, so I don't see why it should be optional here.

other services might have other reasons but eg nextcloud does allow it in a way more complicated way. Either way, as long as we support imperative bots, we should keep this.

> Also, "migration" really doesn't seem to affect much in terms of ASF's functionality. The main thing it seems to do is remove entries that assign a property to its default value (eg. if I define "Enabled": false,, migration will remove that entry since bots are disabled by default), which doesn't provide much benefit to the user.

Because there is currently nothing to migrate. I am to lazy to search but I think the migration works by reading in the old config, doing the migration in code somewhere and then writing it out. If doesn't change any values, you're config is up to date.
