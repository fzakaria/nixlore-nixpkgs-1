From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cosmic Terminal uses software rendering as opposied to GPU rendering
Date: Tue, 16 Jan 2024 23:53:03 +0000
Message-ID: <281423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281423
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cosmic Terminal uses software rendering as opposied to GPU rendering, like it should since it's based on Alacritty. I think this is due to some package not being built along-side Cosmic Terminal. This could be a issue on the Cosmic side, but it seems very likely to be a Nix issue

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Cosmic Terminal
2. Open it
3. See that it doesn't appear in nvtop
4. See that it maxes out one core doing anything remotely intensive e.g. selecting text, opening btop, etc.

### Expected behavior
It uses the GPU and runs decently well even if slightly worse than base Alacrity

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/45698918/cb4fa11a-521b-471a-a4af-d983a8c97546)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@ahoneybun @cole-h

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 24.05 (Uakari), 24.05.20240115.c3e128f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281423
