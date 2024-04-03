From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa : Failed to create icon directory
Date: Wed, 03 Apr 2024 09:49:10 +0000
Message-ID: <301194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301194
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to install a webapp I get the following error : Failed to install system integration: Failed to store web app icons: Failed to create icon directory: Not a directory (os error 20)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install firefoxpwa this way in /etc/nixos/configuration.nix :
```
{ config, pkgs, lib, ... }:
let
  unstable = import <nixos-unstable> {};
in
{
  environment.systemPackages = with pkgs; [
    unstable.firefoxpwa
  ];
  programs.firefox = {
    enable = true;
    package = pkgs.firefox;
    nativeMessagingHosts.packages = with pkgs; [
      browserpass
      unstable.firefoxpwa
    ];
  };
```
3. Install firefox extension https://addons.mozilla.org/fr/firefox/addon/pwas-for-firefox/
4. Try to install any website as a PWA
5. Get the following error : Failed to install system integration: Failed to store web app icons: Failed to create icon directory: Not a directory (os error 20)
6. PWA not installed.

### Expected behavior
Have the PWA installed.

### Notify maintainers
@camillemndn
@pasqui23

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301194
