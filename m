From: "mrmagic223325" <mrmagic223325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blender 4.3.2 crashes under certain conditions
Date: Wed, 01 Jan 2025 04:09:21 +0000
Message-ID: <369850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369850
X-GitHub-Login: mrmagic223325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I installed Blender 4.3.2 from the unstable channel through home-manager.
Any Wavefront OBJ file I open will result in the application freezing and crashing on any input with the following log:
```
OBJ import of 'rpc.obj' took 6.77 ms
GHOST_ASSERT failed: Non-scroll events must have a time-stamp
Aborted (core dumped)
```

I am using Wayland with Hyprland.

Increasing `--log-level` and trying debug mode does not add any more information to the output unfortunately:
```
Switching to fully guarded memory allocator.
Blender 4.3.2
argv[0] = /etc/profiles/per-user/fedora/bin/blender
argv[1] = --python-use-system-env
argv[2] = --log-level
argv[3] = 99
argv[4] = -d
OBJ import of 'minerRocket.obj' took 2.92 ms
GHOST_ASSERT failed: Non-scroll events must have a time-stamp
Aborted (core dumped)
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install blender 4.3.2 through home-manager
2. Try to import any OBJ file
3. click any mouse button or key
4. blender will crash

## Expected behavior

I should be able to interact with Blender.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20241101_2e5759e3`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

## Notify maintainers

@amarshall
@veprbl

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369850
