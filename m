From: "alazyworkaholic" <alazyworkaholic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webex-44.8-0-.0404 fails to start
Date: Mon, 04 Nov 2024 18:53:58 +0000
Message-ID: <353682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353682
X-GitHub-Login: alazyworkaholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Webex silently fails to run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Webex by adding
```
{ config, lib, pkgs, ... }: let
unstable = import <nixos-unstable> { config = { allowUnfree = true; };};
in { environment.systemPackages = [ pkgs.webex ]; }
```
2. Notice that Webex does not appear in gnome's launcher.
3. Open a terminal, type `webex`. Nothing happens
4. type `strace -o webex-strace.txt webex`
[Uploading webex-strace.txt…]()

### Expected behavior
The webex application should start and display its application window on screen.

### Notify maintainers

@uvNikita

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5385.1719f27dd95f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353682
