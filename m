From: "abidingabi" <abidingabi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite-interactive: fails to find readline
Date: Mon, 30 Jun 2025 01:44:36 +0000
Message-ID: <421157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421157
X-GitHub-Login: abidingabi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

As of [this commit](https://github.com/NixOS/nixpkgs/commit/4affcf85e0f6ca2047e7646495ea4545cddb5497), building `sqlite-interactive` fails to produce an output that properly dynamically links to readline or ncurses.

### Steps to reproduce

- `nix shell 'github:nixos/nixpkgs/nixos-unstable#sqlite-interactive'`
- `sqlite3`
- try e.g. Ctrl+A or Ctrl+E, it fails to work
- leave the REPL
- `ldd (which sqlite3)`

### Expected behaviour

sqlite should dynamically link to readline

### Screenshots

on unstable:
![Image](https://github.com/user-attachments/assets/7c03d9f6-2d78-4e87-93dc-5039d998abb9)
notably, no reference to readline

before the linked commit:
![Image](https://github.com/user-attachments/assets/d60ce9a6-f3b0-4894-9dcd-2abd14818e35)
notably, a reference to readline

### Relevant log output

```console

```

### Additional context

If `--readline` is manually added to `configureFlags`, then the configure script fails, complaining about not being able to find readline.

### System metadata

fetching path input 'path:/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/abi/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/abi/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/abi/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/abi/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xi382j979d70zgwvq9bp5xapd1w3ndnc-lix-2.93.1/share`
 - channels(abidingabi): `""`
 - channels(root): `"nixos"`
 - channels(abi): `""`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers

@np 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421157
