From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plugins don't work well for nixpkgs or NixOS
Date: Wed, 15 Feb 2023 23:36:33 +0000
Message-ID: <295035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295035
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

Linux ecosystem does not support loading multiple versions of the same library into the process tree (like `libc.so.6` or `libstdc++.so.6`). Normally `nixpkgs` tries to avoid it by not providing multiple `glibc` versions and by binding libraries at build time.

It is not always feasible or convenient. The best example is `/run/opengl-driver/lib/` maintained by `NixOS`. It has multiple problems:

- [minor] it does not work easily outside `NixOS`
- [major] running OpenGL applications from a `nixpkgs` checkout that does not share identical libraries still tries to load from `/run/opengl-driver/lib/` and mixes different library versions from current `nixpkgs` and from `nixpkgs` that defines a package

I would summarise this problem as:

**Goal**

`nixpkgs` needs to provide a documented mechanism to expose writable plugin path for programs where plugins could be added based on relevant `nixpkgs` state without the fear of mixing incompatible libraries as we do today.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295035
