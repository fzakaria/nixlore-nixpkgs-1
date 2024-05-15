From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Most Window Maker dockapps don't work
Date: Wed, 15 May 2024 19:42:03 +0000
Message-ID: <312019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312019
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I found a way to install the dockapps that exist in nixpkgs, but the only dockapp that *did* work was cputnik (libdockapp also seemed to compile fine, but I'm not sure what it does), the rest had were broken in various ways:
1. AlsaMixer-app doesn't create an executable, so the OS can't find it when you put AlsaMixer-app in the terminal, same thing for wmCalClock
2. wmcube outputs `ERROR: wmcube object-file not found (/usr/share/wmcube/).`
3. wmsm-app and wmsystemtray stop nixos-rebuild, with `undefined variable src` and `undefined variable platforms` respectively.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In configuration.nix, in the package list after `environment.systemPackages = with pkgs; [`, add `windowmaker.passthru.dockapps.<your dockapp here>` (I added as many as I could)
4. `# nixos-rebuild switch`
5. Try to launch them

### Expected behavior
Normally these apps create an icon in your dock that modifies itself to show some info (cputnik shows your cpu and memory usage, for example). They only work on Window Maker though.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I'm using NixOS 23.11

### Notify maintainers

^i'm not sure who to @ there, none of the dockapp .nix files had maintainers mentioned, it's just empty space.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[toimine@adjklfasjga:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.7071.71bae31b7dbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312019
