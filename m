From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Sun, 08 Sep 2024 10:54:49 +0000
Message-ID: <317858.c2336639639@nixpkgs.nixlore.dev>
In-Reply-To: <317858@nixpkgs.nixlore.dev>
References: <317858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317858#issuecomment-2336639639
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry about that. I do remember seeing that style of version strings (24.11pre56789.gfedcba) from the ISO grub menu, but never considered it might be set as `system.stateVersion`. Or that `lib.versionAtLeast` will special-case the `pre` element in that version string (via `builtins.compareVersions`, following [these rules](https://nix.dev/manual/nix/2.18/command-ref/nix-env/upgrade#versions)).

It's not entirely clear where and how to fix this, as the intended format of `stateVersion` is not explicitly spelled out:

The format pre-filled by `nixos-generate-config` is probably the only way most people interact with `stateVersion`, and I've never seen that be anything but the `XX.YY` format.

The option description only mentions the format in this paragraph, but only by example rather than definition:

> For example, if NixOS version XX.YY ships with AwesomeDB version N by default, and is then upgraded to version XX.YY+1, which ships AwesomeDB version N+1, the existing databases may no longer be compatible, causing applications to fail, or even leading to data loss.

The default value comes from `system.nixos.release`, which is described simply as "The NixOS release (e.g. `16.03`)." and defaults to `lib.trivial.release`, which is read from `<nixpkgs/.version>`, which has never been anything but `XX.YY`.

From this I would conclude that the format was intended to be just `XX.YY`, but since it doesn't explicitly forbid appending to it, and the version comparison functions usually used with `stateVersion` do interpret extra version data, there could be *someone* actually using the extra flexibility to express the version constraint "installed from nixos-unstable after 24.05, but before 24.11".

Regardless, I don't think anything within nixpkgs/nixos relies on the `pre` (or much worse, the hash part), and the "pre56789.gfedcba" could reasonably have slipped into the `stateVersion` by accident, and gone unnoticed because it does mostly just continue to work (until you try to validate it). The release ISOs should probably be generated with `system.stateVersion = config.system.nixos.release;` instead.
