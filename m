From: "arsfeld" <arsfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud installation is broken after update to latest unstable
Date: Sat, 09 Mar 2024 22:30:32 +0000
Message-ID: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588
X-GitHub-Login: arsfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My Nextcloud installation is broken after I updated to the latest unstable nixos.

At first I had an error because the `config.override.php` file could not be found (and it failed to `flock` it). It was a symlink pointing to a non-existing file. I removed it, then got an error that the apps folder was not writable.

I've now removed the `config.php` file in hopes it would recreate it, but instead it creates an empty file and complains the config is invalid. I'm not sure what to do next.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a nextcloud installation pre- #280600
2. Update to latest nixos unstable
3. Nextcloud stops working

### Expected behavior
Nextcloud to still work after updating

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(arosenfeld): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294588
