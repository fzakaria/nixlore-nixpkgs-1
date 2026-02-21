From: "JustArchi" <JustArchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add --no-config-migrate run argument
Date: Sat, 21 Feb 2026 02:15:43 +0000
Message-ID: <287674.rc2835702992@nixpkgs.nixlore.dev>
In-Reply-To: <287674.rc1494477163@nixpkgs.nixlore.dev>
References: <287674@nixpkgs.nixlore.dev> <287674.rc1494477163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287674#discussion_r2835702992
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

Migration doesn't include only cleaning up config files from default values and reformatting - especially in the past ASF used to refactor some config values as new ones were introduced, e.g. what used to be `Paused: true` in the bot config got converted into appropriate `FarmingPreferences: +1` at some point.

Such compat is not however implemented for indefinite future - after 1 to 2 releases I tend to remove the old migration code, in order to not pollute codebase with settings that existed e.g. 10 years ago. People that are not running ASF at least once per month and updating to latest stable in the process are not necessarily going to be covered - they may need to update configs themselves if they want to keep previously enabled functionality.

I'm not making a call whether this should or should not be enabled for nix however - that's up to the maintainers. ASF allows you to decide and yeah I don't believe making it on per-bot basis makes any sense whatsoever - the main rationale was precisely to make read-only input configs possible without forcing write permission on them. For people that know what they're doing, i.e. are aware that they need to keep up with changelogs and adapt their configs themselves, this is completely viable pick. But it's definitely not a default option for a reason - not only due to possible ASF changes, but also to keep it clean if e.g. some option changed default value and you've been using that default value already.

My advice would be to consider whether this is read-only input which is not supposed to be changed by the user, or normal app interaction allowing writes (not only by migration, but e.g. ASF-ui too). Unless read-only scenario is considered wanted, keeping the default of auto-migration enabled should be preferred.
