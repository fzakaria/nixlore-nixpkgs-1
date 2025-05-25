From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 16:22:26 +0000
Message-ID: <385143.rc2106246152@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106246152
X-GitHub-Login: ElvishJerricco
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

*This* is what was wrong with the descriptions. Rather than changing it from `` `foo` `` to ``[`foo`](#opt-foo)``, it should have been changed to `` {option}`foo` ``
