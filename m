From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blueman doesn't use locales
Date: Thu, 05 Sep 2024 02:00:07 +0000
Message-ID: <339683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339683
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
blueman-manager and blueman-applet don't show up in different languages when one's locale is set to a supported locale. The locale files are in the derivation, but don't seem to be used. I have verified that the locales that I have tried have translations for the text I am looking at.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the following then `nixos-rebuild switch`:
```
i18n.defaultLocale = "es_MX.UTF-8";`
hardware.bluetooth.enable = true;
services.blueman.enable = true;
```
2. Reboot (maybe just log out and in or restart display manager?)
3. Run blueman-manager and/or blueman-applet

### Expected behavior
The text should be in Spanish

### Additional context
Running `systemctl status blueman-mechanism.service` does show the following, not sure if this service is relevant or not:
```
Locale not supported by C library.
Using the fallback 'C' locale.
```
### Notify maintainers
@abbradar 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.20240830.6e99f2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339683
