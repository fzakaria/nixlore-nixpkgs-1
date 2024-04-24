From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: homepage-dashboard service is automatically disabled (start script broken)
Date: Wed, 24 Apr 2024 17:40:17 +0000
Message-ID: <306596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306596
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I added `services.homepage-dashboard` to my config with a minimal config for `bookmarks` and `services`.
systemd automatically disables the service after a start attempt.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
The created systemd service `homepage-dashboard.service` should be startable

### Screenshots
N/A

### Additional context

The script invoked from `homepage-dashboard.service` `exec` seems invalid
```sh
❯ sudo cat /nix/store/9vxkymwdpzxhbihf430q7cqbss3gnjz1-homepage-dashboard-0.8.11/bin/homepage
#! /nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash -e
export PORT=${PORT-'3000'}
export HOMEPAGE_CONFIG_DIR=${HOMEPAGE_CONFIG_DIR-'/var/lib/homepage-dashboard'}
exec "/nix/store/9vxkymwdpzxhbihf430q7cqbss3gnjz1-homepage-dashboard-0.8.11/share/homepage/server.js"  "$@"
```
The prefix `HOMEPAGE_CONFIG_DIR-` seems invalid.
The line should just be
`export HOMEPAGE_CONFIG_DIR='/var/lib/homepage-dashboard'`

### Notify maintainers
@jnsgruk (I hope it's ok to ping you for this)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.27, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306596
