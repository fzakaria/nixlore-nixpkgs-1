From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to enable fcitx5
Date: Wed, 04 Sep 2024 12:10:01 +0000
Message-ID: <339521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339521
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Failed to enable fcitx5

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable fcitx5:
```nix
 i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
};
```
2. run `nixos-rebuild`, and it reports:
```
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'attrsets' missing

       at /nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source/nixos/modules/i18n/input-method/fcitx5.nix:126:7:

          125|       in
          126|       lib.attrsets.mergeAttrsList [
             |       ^
          127|         (lib.optionalFile "config" (lib.generators.toINI { }) cfg.settings.globalOptions)
```
### Notify maintainers

@Stunkymonkey

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.11 (Vicuna), 24.11.20240831.12228ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339521
