From: "JustArchi" <JustArchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add --no-config-migrate run argument
Date: Mon, 23 Feb 2026 08:15:34 +0000
Message-ID: <287674.rc2839550987@nixpkgs.nixlore.dev>
In-Reply-To: <287674.rc1494477163@nixpkgs.nixlore.dev>
References: <287674@nixpkgs.nixlore.dev> <287674.rc1494477163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287674#discussion_r2839550987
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

The primary reason why ASF has the support only for latest stable is due to the foundation it's based on: it's third-party tool for Steam platform which I do not control. Steam is breaking stuff on usual basis, older versions are only more and more broken as the same time goes on, and at one point Valve changed so much that **all** ASF versions, latest stable as well as every single one ever released before, were broken to the point even logging in was impossible. Imagine now you intend to support that version for the upcoming 6 months, I don't know how, through a miracle perhaps.

Of course you could backport a hotfix, a patch or whatever, that's understandable and how pretty much every single project operates. I'm ignoring for a second such "fix" could affect the whole program codebase including its dependencies, because that was the case with the issue I mentioned above, so it's not a patch, it's completely new untested release.

The thing is, ASF also has maintenance burden, there's mostly one guy doing stuff there (me) - fixing the problem first and foremost is an issue, supporting older versions is just not viable because like in the case mentioned above, I'd need to hotfix every single ASF release in the last 6 months, just because somebody perhaps is using that version somewhere else. This is why I was striking for some kind of balance and the current release cycle, in my opinion at least, matches that balance and offers reliable software in stable releases, as well as appropriate testing and preparation for upcoming changes in form of pre-releases for advanced users.

Everybody is welcome to use whatever version they deem as wanted, but unfortunately from my experience, running obsolete ASF version will sooner or later just break on its own, only when and whether in part or entirely is the question, this is also why updates are optional, yet enabled by default, because it's just not really viable otherwise.
