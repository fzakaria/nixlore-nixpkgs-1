From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about the use of `sudo` and `--use-remote-sudo` with `nixos-rebuild` (`switch`)
Date: Sun, 13 Jul 2025 10:36:55 +0000
Message-ID: <381814.c3066936914@nixpkgs.nixlore.dev>
In-Reply-To: <381814@nixpkgs.nixlore.dev>
References: <381814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381814#issuecomment-3066936914
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The context is that the NixOS manual currently recommends --use-remote-sudo for local activation for what I consider to be dubious reasons and I think we should probably undo that change.

Yes please, let's revert. I am confident that `--sudo`/`--use-remote-sudo` works for Flake-based systems since there is no confusion between "root and current user", but I am not completely sure that it works correctly for channel based systems.

There is the `--upgrade`/`--upgrade-all` flag like @eclairevoyant cited, ~~but also during the derivation build I think it will not work correctly since it will run `nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel` as the current user instead of root, and I am pretty sure this is not what we want. Even if those 2 cases are fixed, what we do for `--target-host`?~~

Also using `--use-remote-sudo` for local derivations is silly. Both `nixos-rebuild` and `nixos-rebuild-ng` supports `--sudo` now (`nixos-rebuild-ng` even warns if `--use-remote-sudo` is used).
