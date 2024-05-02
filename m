From: "sanxus" <sanxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Confused instruction about migrating `networking.networkmanager.extraConfig` to use the ini generator
Date: Thu, 02 May 2024 02:55:16 +0000
Message-ID: <308419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308419
X-GitHub-Login: sanxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

In file `nixpkgs/nixos/modules/services/networking/networkmanager.nix`:
```nix
(mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
  This option was removed in favour of `networking.networkmanager.settings`,
  which accepts structured nix-code equivalent to the ini
  and allows for overriding settings.
  Example patch:
  ```patch
      networking.networkmanager = {
  -    extraConfig = '''
  -      [main]
  -      no-auto-default=*
  -    '''
  +    extraConfig.main.no-auto-default = "*";
  ...
```

The code suggests option `networking.networkmanager.extraConfig` has been removed.
However, in given example, it's still using `networking.networkmanager.extraConfig`.

This leads to a confusion.

## Proposal

Change it to `networking.networkmanager.settings`.

## Checklist

<!-- make sure this issue is not redundant or obsolete -->

- [ ] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ ] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308419
