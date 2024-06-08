From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenTabletDriver user service is missing
Date: Sat, 08 Jun 2024 13:15:01 +0000
Message-ID: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
OpenTabletDriver user service is missing so I have to manually run `otd-daemon`.

I'm using this in my config:
```nix
  hardware.opentabletdriver = {
    enable = true;
    daemon.enable = true;
  };
```
And yet there is no systemd service:
```console
 ❯ systemctl --user status opentabletdriver.service
Unit opentabletdriver.service could not be found.
```
`systemctl --user --all` shows:
```
  UNIT                          LOAD      ACTIVE   SUB       DESCRIPTION 
● opentabletdriver.service      not-found inactive dead      opentabletdriver.service
```
My dotfiles for reference: https://github.com/CrumblyLiquid/dotfiles

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the snippet in your configuration
2. Open the OpenTabletDriver GUI
3. The GUI can't connect to the daemon and will time out with `Daemon Connection Error: Connecting to daemon has timed out. Verify that OpenTabletDriver.Daemon is running.`

### Expected behavior
The OTD user service should be present and should automatically start with the DE/WM.

### Notify maintainers
@thiagokokada

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240605.e8057b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8s55w0927lh3mdbkxf434zb0c5hqsz8z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318274
