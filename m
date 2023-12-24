From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix channel 23.11: bluez and bluezFull conflict
Date: Sun, 24 Dec 2023 17:32:21 +0000
Message-ID: <276508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276508
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In channel NixOS 23.05, bluezFull worked, and all the bluez plugins worked great.

In channel NixOS 23.11, it's indicated that `'bluezFull' has been renamed to/replaced by 'bluez'` , however, bluez plugins are not working for me.

This is apparent when I try to connect a Playstation 4 controller via bluetooth. I am able to pair the bluetooth controller, but it does not work, and immediately the controller turns off.

Is it confirmed that bluez is the sole replacement of bluezFull, including all the bluezFull Plugins?
Is there a way to manually add all bluez plugins? I guess it's one of the Nix pkgs.
Or, what would be the best solution? Switching back to NixOS channel 23.05?

The following error occurs when you try to build with `pkgs.bluezFull`:
```
error:
       … while calling the 'head' builtin

         at /nix/store/59idipklvxzlzf6p4jdz9j1gf0r404j1-nixos-23.11/nixos/lib/attrsets.nix:922:11:

          921|         || pred here (elemAt values 1) (head values) then
          922|           head values
             |           ^
          923|         else

       … while evaluating the attribute 'value'

         at /nix/store/59idipklvxzlzf6p4jdz9j1gf0r404j1-nixos-23.11/nixos/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'bluezFull' has been renamed to/replaced by 'bluez'

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `pkgs.bluez` to configuration.nix file to install bluez

### Expected behavior
bluez plugins aren't working: Playstation 3/4 controllers can pair, but fail to stay connected.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276508
