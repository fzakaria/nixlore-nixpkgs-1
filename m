From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:42:57 +0000
Message-ID: <338223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for change

There are two main constants that are used for the "default priority" in Nixpkgs: 0 and 5. One of these is actually the Nix default (5). Let's unify on that.

## Description of changes

- [x] Searched for `priority or` treewide, adjusted as needed.

## Things done

From `nixpkgs-review rev HEAD`, I see the following rebuilds:

<dl>
    <dt>nixos-install-tools</dt><dd>Rebuilt because it depends on the nixos tree</dd>
    <dt>disko</dt><dd>Rebuilt because of `nixos-install-tools`</dd>
    <dt>dropbox</dt><dd>`nix-diff` says the outPath changed but nothing else. 🤔 </dd>
    <dt>dropbox-cli</dt><dd>Because `dropbox`</dd>
    <dt>dropbox-cli.nautilusExtension</dt><dd>Because `dropbox`</dd>
    <dt>mate.caja-dropbox</dt><dd>Because `dropbox`</dd>
    <dt>nixpkgs-manual</dt><dd>Because `lib.meta` addition</dd>
</dl>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/338223
base-commit: a1a0f19f00dec364495697c2a8891ed8cff6e0b9
