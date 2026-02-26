From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Thu, 26 Feb 2026 04:27:17 +0000
Message-ID: <379764.c3963893638@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-3963893638
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to append "gccarch-skylake". This is my configuration.nix snippet:
```
{ config, pkgs, lib, nix, ... }:

{
  nix.settings.system-features = lib.mkForce (nix.settings.system-features ++ [ "gccarch-skylake" ]);

..... more config options .....
}
```
and nix-rebuild fails with:
```
error:
       … while calling the 'head' builtin
         at /nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."nix/nix.conf".source':

       … while evaluating the option `nix.settings.system-features':

       … while evaluating the module argument `nix' in "/etc/nixos/nixCfg/devices/vostro.nix":

       … noting that argument `nix` is not externally provided, so querying `_module.args` instead, requiring `config`

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'nix' missing
       at /nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos/lib/modules.nix:685:13:
          684|             "noting that argument `${name}` is not externally provided, so querying `_module.args` instead, requiring `config`"
          685|             config._module.args.${name}
             |             ^
          686|           )
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
How to overcome this?
