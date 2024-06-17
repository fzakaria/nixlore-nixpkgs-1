From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mattermost-desktop
Date: Mon, 17 Jun 2024 07:53:15 +0000
Message-ID: <320473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320473
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *mattermost-desktop*

### Build log
```
> sudo nixos-rebuild switch -v --option eval-cache false
$ sudo cat /proc/sys/kernel/hostname
$ nix --extra-experimental-features nix-command flakes build --out-link /tmp/nixos-rebuild.Afyvde/nixos-rebuild /etc/nixos#nixosConfigurations."nixos".config.system.build.nixos-rebuild -v --option eval-cache false
$ exec /nix/store/nqi5bwhl15p2jh96ylqfkxxnc76aqz1d-nixos-rebuild/bin/nixos-rebuild switch -v --option eval-cache false
$ sudo cat /proc/sys/kernel/hostname
building the system configuration...
Building in flake mode.
$ nix --extra-experimental-features nix-command flakes build /etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel -v --option eval-cache false --out-link /tmp/nixos-rebuild.F1iXjs/result
error:
       … while calling the 'head' builtin

         at /nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘electron-28.3.1’ in /nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source/pkgs/development/tools/electron/binary/generic.nix:36 is marked as insecure, refusing to evaluate.
```
### Additional context

Electron 28 [is EOL](https://releases.electronjs.org/releases/stable?version=28) and `mattermost-desktop` has it as an explicit dependency: https://github.com/NixOS/nixpkgs/blob/e9ee548d90ff586a6471b4ae80ae9cfcbceb3420/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix#L4

I patched it in my own fork of nixpkgs to just use `electron` instead of hardcoding the version and that seems to work fine. Is there a reason why it is pinned to a specific electron version?

### Notify maintainers

@jokogr

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.05 (Uakari), 24.05.20240617.b410308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bf39d47qwgaww9yxhig2jswnij0x0zcm-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320473
