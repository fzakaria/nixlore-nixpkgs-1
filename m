From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 18:14:36 +0000
Message-ID: <385143.rc2027519739@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2027502045@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2027502045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2027519739
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +253,251 @@ in
> [...]
> +          `maxDesyncAge` set to `14` (the default), then your packages will always be on
> +          a version of `nixpkgs` that is at most two weeks old.
> +          If no such version has a passing build for one week, then the `mixos-rebuild`
> +          service will still fail.
> +
> +          Finally, note that overlays are not taken into account inside desyncs. This is
> +          because, otherwise, evaluation would enter infinite loops.
> +          If you need to overlay your desyncs, you can use the `desync.*.overlays` option.

Oh, I see. You're using the `nixpkgs.overlays` to implement your desynced packages.

Maybe we could avoid this inf-rec by having an internal option: `nixpkgs.finalOverlays` or something?

The `nixpkgs` module would simply define `nixpkgs.finalOverlays = cfg.overlays`, while other internal implementation, like the desync module, could additionally write to the `nixpkgs.finalOverlays` option, while still reading from the `nixpkgs.overlays` option.

Even so, it feels like some users would want their overlays to be considered in desyncs while other users may not. So we'd probably also need some boolean toggle.

I guess this idea is fine to be left out of scope for this initial PR. If you like the idea, maybe add a TODO comment?
