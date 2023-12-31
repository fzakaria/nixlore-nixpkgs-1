From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyside6: Include missing wheels and scripts
Date: Sun, 31 Dec 2023 07:01:15 +0000
Message-ID: <277849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277849
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

1. The `pyside6` package has some wheels, `pyside6-essentials` and `pyside6-addons` that are not added in the package itself. They do exist in the `pyside6` package over at PyPI.

2. The existing console scripts do not exist (presumably because `PySide6.scripts` is not included.

### Steps To Reproduce
Steps to reproduce the behavior for 2:
1. `nix-build -A python311Packages.pyside6` in local nixpkgs
2. `cat result/lib/python3.11/site-packages/PySide6.egg-info/entry_points.txt`
3. See all the entry points which should exist as binaries but don't

### Expected behavior
All those entry points should exist as, well, entry points.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/43472218/ea74280b-1506-4e69-858a-f5c3ad4795aa)

### Additional context
This came to light here: https://github.com/NixOS/nixpkgs/pull/269569#issuecomment-1826254650 by @chayleaf.

### Notify maintainers

@gebner @Enzime

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277849
