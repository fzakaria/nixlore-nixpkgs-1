From: "PhilVoel" <PhilVoel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samrewritten .desktop file contains incorrect path
Date: Mon, 19 Aug 2024 22:39:26 +0000
Message-ID: <335934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335934
X-GitHub-Login: PhilVoel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `samrewritten` package contains a prebuilt `.desktop` file which links to `/usr/bin/samrewritten` which obviously won't work on NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `samrewritten` to system packages
2. Try to open it from application launcher 
3. It won't find the executable

### Expected behavior
The `Exec` field in the `.desktop` file should point to the actual executable in the nix store

### Additional context
Running a simple `sed` script to replace the offending line with `$out` during the build might already be able to fix the issue.

### Notify maintainers
@ludovicopiero

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240611.47b604b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/0vpk9v6rj551q42ym4h9qrdx9xxxhcsg-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335934
