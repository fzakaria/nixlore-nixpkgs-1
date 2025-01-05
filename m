From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fontforge: fix dejavu_fonts compilation on darwin, enable Python 3.13 support
Date: Sun, 05 Jan 2025 01:22:28 +0000
Message-ID: <371027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371027
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported in https://github.com/NixOS/nixpkgs/pull/367807#issuecomment-2565152508 by @niklaskorz (thanks) there's a bad build break on staging for aarch64-darwin where dejavu_fonts fails to build. The root cause is the `wrapProgram` around fontforge triggering some build scripts to fail.

Rather than fixing the Python load path using `wrapProgram`, we can fix it with a short patch during program initialization.

This involves cherry-picking a few fixes from upstream (see commits for details).

We also true up the commits that are cherry-picked to _just_ things committed to the main repository (no closed PRs, etc.)

Previously:

- https://github.com/NixOS/nixpkgs/pull/355789
- https://github.com/NixOS/nixpkgs/pull/367807

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371027
base-commit: f9115f9d607784db5ecdc4457cfc08cb9383ac1a
