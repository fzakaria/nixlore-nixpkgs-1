From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xserver.xkb: deprecation warnings missing
Date: Wed, 06 Dec 2023 16:53:19 +0000
Message-ID: <272510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272510
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In https://github.com/NixOS/nixpkgs/pull/259891 and https://github.com/NixOS/nixpkgs/pull/264787, xkb options were moved, and the old options were deprecated. However, when using the deprecated options on recent unstable (https://github.com/NixOS/nixpkgs/commit/e92039b55bcd58469325ded85d4f58dd5a4eaf58), I'm not seeing any warning that the old options are deprecated.

### Steps To Reproduce

Build a nixos configuration with
```
services.xserver.xkbOptions = "caps:escape";
```
### Expected behavior

Seeing warnings.

### Additional context

I've tried to build from the commit where the PR was merged into master, but I didn't get any warning either.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/cjvwy2rr87ir1nb6wvs9n6lvbnzlqrdg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272510
