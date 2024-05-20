From: "CaptainLexington" <CaptainLexington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freshrss does not create systemd service
Date: Mon, 20 May 2024 16:50:10 +0000
Message-ID: <313180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313180
X-GitHub-Login: CaptainLexington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When enabling freshrss and rebuilding, no freshrss systemd service is started.
### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.freshrss.enable = true;` (as well other requirements for minimal config)
2. `sudo nixos-rebuild switch` (with `--flake`, for me)
3.  `systemctl status freshrss`
`Unit freshrss.service could not be found.`
4. `systemctl list-units`
The only freshrss units are `phpfpm-freshrss` and `freshrss-udpater.timer`.
6. Navigate to `localhost:8080` in browser.
Unable to connect.

### Expected behavior
A service with `freshrss.service` (or something?) is created and runs automatically. The http server is accessible from a browser.

### Additional context
I initially tried running in a container, but running on the host OS had the same result

### Notify maintainers
@etu @Stunkymonkey @mattchrist 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240517.bacb850`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313180
