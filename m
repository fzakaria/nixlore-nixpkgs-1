From: "LaMavia" <LaMavia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Fri, 20 Jun 2025 16:05:42 +0000
Message-ID: <389149.c2992152019@nixpkgs.nixlore.dev>
In-Reply-To: <389149@nixpkgs.nixlore.dev>
References: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149#issuecomment-2992152019
X-GitHub-Login: LaMavia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now getting the same error rebuilding my system config after `nix flake update`. Here's my config https://github.com/LaMavia/nix-config, and the error:

```sh
error:
       … while calling the 'head' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cython-0.29.37.1 not supported for interpreter python3.13
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/mavia/.nixos#nixosConfigurations."nixos".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.
```
