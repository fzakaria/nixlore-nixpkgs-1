From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Tue, 26 Mar 2024 17:11:04 +0000
Message-ID: <299250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In #298177, @alyssais pointed out that:

> `stdenv.isLinux` is not a sufficient check for whether `elfutils` is supported, because it's not supported on static Linux.

I went through every mention of elfutils and any that were gated on `stdenv.isLinux` are moved to 

1. `lib.meta.availableOn stdenv.hostPlatform elfutils` (if in `buildInputs`) 
2. `lib.meta.availableOn stdenv.buildPlatform elfutils` (if in `nativeBuildInputs`)

... just as #298177 did for `glib`.

There are many other ungated uses of `elfutils`, and I didn't touch those.

I've targeted staging for this PR out of an abundance of caution, though it ought to be a pure refactor.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299250
base-commit: 44f4ca9ce45042cf6cdaa2f89fc19844f40c12cd
