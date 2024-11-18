From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 24.11: jetbrains.plugins.addPlugins no longer finds github-copilot
Date: Mon, 18 Nov 2024 00:20:06 +0000
Message-ID: <356840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356840
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I am unable to add official GitHub Copilot plugin to Rider (haven't tried with other JetBrains products):

> error: Could not resolve plugin github-copilot

## Steps To Reproduce

Steps to reproduce the behavior:

1. Config
```nix
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "rider"
      "rider-with-plugins"
    ];

   environment.systemPackages = with pkgs; [
    (jetbrains.plugins.addPlugins jetbrains.rider ["github-copilot" "nixidea"])
    ...
  ];
```
## Expected behavior

Configuration builds. Rider has GitHub Copilot plugin

## Screenshots

## Additional context

I believe this is a regression since 24.05

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11beta708443.057f63b6dc1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@Followin @wegank

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356840
