From: "maxbol" <maxbol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangd can't find stdlib headers when run in darwin stdenv
Date: Sat, 09 Nov 2024 13:25:52 +0000
Message-ID: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768
X-GitHub-Login: maxbol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the darwin stdenv, clangd does not seem to find headers to stdlib files. Using the /usr/bin/clangd that ships with xcode fixes the issue.

I would assume clangd should be able to find stdlib headers in the darwin stdenv. This seems to have been working prior to the big Apple SDK reimplementation in nixpkgs.

Building with gcc/clang/llvm etc works as expected. But LSP seems confused.

### Steps To Reproduce
Steps to reproduce the behavior:
0. Be a Mac user.
1. Clone repository https://github.com/maxbol/clangdarwin-minimal-reproduce
2. Enter a dev shell with `nix develop`
3. Run `clangd --check=./main.c`
4. Notice complaint about missing `stdlib.h`
5. Uncomment line in `flake.nix` that puts /usr/bin at the front of the path.
6. Repeat step 3.
7. Notice how everything works fine.

### Expected behavior
Clangd finds the stdlib headers in the darwin stdenv.

### Screenshots
With /nix/*/bin/clangd:
https://github.com/user-attachments/assets/09028958-cd43-44a3-b9df-369dc821d556

With /usr/bin/clangd:
https://github.com/user-attachments/assets/f083b6fe-cbfc-46e2-a1e5-f0aaccefab77

### Additional context
Worked as "expected" (could well be because of impurities that I was unknowingly depending on) until updating my local nix-profile to lastest nixos-unstable.

### Notify maintainers
@reckenrode - sorry if this is not about you, had a little difficulty understanding who was the maintainer of the darwin stdenv.

### Metadata

❯ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354768
