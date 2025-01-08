From: "mymindstorm" <mymindstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Wed, 08 Jan 2025 05:27:57 +0000
Message-ID: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034
X-GitHub-Login: mymindstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have the following in my configuration:

```nix
programs.sway.enable = true;
programs.niri.enable = true;
```

This produces the following error:

```nix
error:
       … while calling the 'head' builtin
         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services':

       … while evaluating definitions from `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/services/logging/logrotate.nix':

       … while evaluating the option `services.logrotate.enable':

       … while evaluating the option `users.groups':

       … while evaluating definitions from `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/config/resolvconf.nix':

       … while evaluating the option `networking.resolvconf.enable':

       … while evaluating the option `environment.etc':

       … while evaluating definitions from `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/config/xdg/portal.nix':

       … while evaluating the option `xdg.portal.enable':

       … while evaluating definitions from `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/config/xdg/portals/wlr.nix':

       … while evaluating the option `xdg.portal.wlr.enable':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `xdg.portal.wlr.enable' has conflicting definition values:
       - In `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/programs/wayland/sway.nix': true
       - In `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/nixos/modules/programs/wayland/niri.nix': false
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

## Expected behavior

sway and niri are both installed on my system.

## Additional context

This appears to be caused by these two lines:

https://github.com/NixOS/nixpkgs/blob/dfc2a331f2acbcecae02739a68b9a33e61a03a9b/nixos/modules/programs/wayland/niri.nix#L45

https://github.com/NixOS/nixpkgs/blob/dfc2a331f2acbcecae02739a68b9a33e61a03a9b/nixos/modules/programs/wayland/wayland-session.nix#L22

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`
 ```

## Notify maintainers

@getchoo 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372034
