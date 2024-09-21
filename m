From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XKB comma-separated string options should be lists
Date: Sat, 21 Sep 2024 20:58:27 +0000
Message-ID: <343579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343579
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As seen at https://github.com/NixOS/nixpkgs/blob/c04d5652cfa9742b1d519688f65d1bbccea9eb7e/nixos/modules/services/x11/xserver.nix#L370 (but missing from https://github.com/NixOS/nixpkgs/blob/c04d5652cfa9742b1d519688f65d1bbccea9eb7e/nixos/modules/services/x11/xserver.nix#L392-L399, as seen in a [forum post](https://discourse.nixos.org/t/multible-xkb-keyboard-layouts/10219/2) and demonstrated [elsewhere](https://gitlab.com/engmark/root/-/merge_requests/637/diffs?commit_id=9b94a2fa24b6f8ae0bad903b2895f487b5afa2f2)), several of the XKB options under `services.xserver.xkb` are comma-separated strings. It would be better for user experience if these options were explicitly lists, concatenated at build time instead of manually by the user.

As a secondary issue, options `services.xserver.xkb.layout` and `services.xserver.xkb.variant` are comma-separated lists despite their names. They should probably be renamed to be plural`services.xserver.xkb.layouts` and `services.xserver.xkb.variants`.

Third, a link to the upstream documentation for these options would be very useful to understand the details when necessary.

A gradual migration path could look like this (I'm treating `services.xserver.xkb.variant` as a stand-in for all the options relevant for this issue):

1. Improve documentation by mentioning that `services.xserver.xkb.variant` is actually a comma-separated list, and by adding links to documentation in all the relevant options.
2. Add `services.xserver.xkb.variants` of type `lib.types.listOf lib.types.str`. Treat specifying both singular and plural values as an error, rather than concatenating them, for simplicity.
3. (Change `services.xserver.xkb.options` to be *either* a list or a string, if possible, with a deprecation warning about the string type.)
4. Warn about `services.xserver.xkb.variant` going away in favour of `services.xserver.xkb.variants`.
5. Delete the deprecated options and types.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11pre681973.99dc8785f6a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343579
