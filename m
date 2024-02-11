From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [API design] Bootloaders in NixOS
Date: Sun, 11 Feb 2024 15:19:38 +0000
Message-ID: <288062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288062
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bootloaders in NixOS suffers from various API design issues, e.g. direct boot requires a lot of hacks to disable various assertion checks or assumptions in the rest of the system code.

In addition, it's not obvious how should behave:

- bootloader composition: the fact of enabling multiple bootloaders 
- bootloader chaining: the fact of building a new bootloading chain from existing bootloaders chained
- bootloader extension: extending NixOS with a new out-of-tree bootloader or modifying an existing bootloader

https://github.com/NixOS/nixpkgs/pull/244907 attempts to move things a bit.

[@roberth writes](https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483489111):

> Basically what I'm proposing is to change e.g. boot.loader.systemd-boot etc to be a submodule, each of which can individually import a module with just these options at the top level.
> It does change the structure of the options module argument a bit, changing e.g. options.boot.loader.systemd-boot to an option instead of a tree of options. Not sure what's the trade-off here; whether that's a change worth making.

[@pennae mention that `supportsInitrdSecrets` is better off to be a `uniq bool`](https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271367699), this enables:
> we should still catch accidental assignments by users though.

There's more work to do in the future after this PR lands, this aims to track this work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288062
