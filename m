From: "SullivanNagler" <SullivanNagler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: minecraft
Date: Fri, 27 Sep 2024 14:09:58 +0000
Message-ID: <344888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344888
X-GitHub-Login: SullivanNagler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pkgs.minecraft*

### Build log
pkgs.minecraft
```
       … while calling the 'head' builtin

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘minecraft-launcher-2.2.1441’ in /nix/store/66wih7h86q9x7aj88isn92gdssfg3d5d-nixos-24.05/nixos/pkgs/games/minecraft/default.nix:148 is marked as broken, refusing to evaluate.



```
### Additional context

I use nixos-24.05
### Notify maintainers
@ryantm
[Carles Pagès](https://github.com/cpages) <[page@ruiec.cat](mailto:page@ruiec.cat)>
[Ryan Mulligan](https://github.com/ryantm) <[ryan@ryantm.com](mailto:ryan@ryantm.com)>

### Metadata
I’m new to nixos, i havn’t succed to show the metadata, if you need more info, i’m ready to help.
By the way the compiler is ok if i use ’nixpkgs.config.allowBroken = true;’ but in 1.21.3 the game dosn’t work and the code of exit is : 0
Thanks in advance

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344888
