From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Menu generation is broken in e16 package
Date: Sun, 23 Jun 2024 07:01:33 +0000
Message-ID: <321918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321918
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In the e16 (enlightenment) window manager, menus are not generated dynamically, but rather via a script called `e_gen_menus`. The version build by current nixpkgs has the following issues on NixOS:
 - The script fails to run from the menu, as it hard-codes the interpreter path as `/usr/bin/python3`
 - The script does not find `.desktop` files for most Nix-installed applications, as it does not search in `/run/current-system/sw/share/applications`, so even if the script is manually run with `python3` the menu is quite empty

I'll be submitting an MR to address this problem, as I already have a locally-tested fix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `e16`
2. Launch an X session with `e16` as the window manager
3. Note error on launch that menus could not be generated

### Expected behavior

The correct behaviour is that `e_gen_menus` should run without error, and pick up any `.desktop` files for applications installed via Nix. The generated menu file should then populate the menu list with installed applications.

### Notify maintainers

@romildo 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.34, NixOS, 24.05 (Uakari), 24.05.1695.dd456de7e08c
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321918
