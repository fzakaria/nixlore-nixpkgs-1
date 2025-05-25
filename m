From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 17:33:10 +0000
Message-ID: <385143.rc2106262163@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2106246152@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2106246152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106262163
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -178,12 +261,264 @@ in
> [...]
> +          at most two weeks old.
> +          If no such version has a passing build for two weeks, then the `mixos-rebuild`
> +          service will still fail.
> +
> +          Finally, note that overlays are not taken into account inside desyncs. This is
> +          because, otherwise, evaluation would enter infinite loops.
> +          If you need to overlay your desyncs, you can use the
> +          [`desync.*.overlays`](#opt-system.autoUpgrade.desync._name_.overlays) option.

It should maybe have been changed to both at the same time. If this ends up being the only remaining hurdle, I'll be happy to add `{option}` before all options, but we do need the brackets to make the linking happen in practice.
