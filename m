From: "Caellian" <Caellian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conky build is incorrect
Date: Sun, 05 Jan 2025 05:56:32 +0000
Message-ID: <371064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371064
X-GitHub-Login: Caellian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `MAINTAINER_MODE` [is enabled](https://github.com/NixOS/nixpkgs/blob/d29ab98cd4a70a387b8ceea3e930b3340d41ac5a/pkgs/os-specific/linux/conky/default.nix#L176) for conky builds.
It's intended only for development, [see details](https://github.com/brndnmtthws/conky/issues/2131#issuecomment-2571425256).
- Latest `main` (post 1.22.0), adds `REPRODUCIBLE_BUILD` which should be enabled (doesn't hurt to do it early). This flag disables use of (s)ccache for now and will later simplify package maintenance on your side.
- To enable testing use new `BUILD_TESTING` flag. To run tests automatically, enable `RUN_TESTS`.

Last two changes aren't part of a release yet, but the first issue hurts performance because it's effectively an "-O0" flag.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371064
