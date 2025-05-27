From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: handleTest -> runTest, batch 1
Date: Tue, 27 May 2025 13:50:00 +0000
Message-ID: <410569.c2912592882@nixpkgs.nixlore.dev>
In-Reply-To: <410569@nixpkgs.nixlore.dev>
References: <410569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410569#issuecomment-2912592882
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll make a guess and say this change broke at least the eval of unstable-small.

```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.tests.latestKernel.login.x86_64-linux: does not exist
nixos.tests.latestKernel.login.aarch64-linux: does not exist
nixos.tests.login.x86_64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling the 'head' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling the 'deepSeq' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the option `nodes.machine.system.build.toplevel':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.machine.assertions':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/system/boot/kernel.nix':

       … while evaluating the option `nodes.machine.boot.kernelPackages':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/login.nix':

       … while evaluating the module argument `latestKernel' in "/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/login.nix":

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'latestKernel' missing
       at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/modules.nix:652:66:
          651|       extraArgs = mapAttrs (
          652|         name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
             |                                                                  ^
          653|       ) (functionArgs f);
nixos.tests.login.aarch64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling the 'deepSeq' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the option `nodes.machine.system.build.toplevel':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.machine.assertions':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/system/boot/kernel.nix':

       … while evaluating the option `nodes.machine.boot.kernelPackages':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/login.nix':

       … while evaluating the module argument `latestKernel' in "/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/login.nix":

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'latestKernel' missing
       at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/modules.nix:652:66:
          651|       extraArgs = mapAttrs (
          652|         name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
             |                                                                  ^
          653|       ) (functionArgs f);
nixos.tests.containers-imperative.x86_64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling the 'head' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling the 'deepSeq' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the option `nodes.machine.virtualisation.qemu.options':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/virtualisation/qemu-vm.nix':

       … while evaluating the option `nodes.machine.virtualisation.additionalPaths':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/containers-imperative.nix':

       … while evaluating the module argument `pkgs' in "/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/services/hardware/bluetooth.nix":

       … while evaluating the option `nixpkgs.localSystem':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/containers-imperative.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'localSystem' missing
       at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/containers-imperative.nix:35:52:
           34|             modules = lib.singleton {
           35|               nixpkgs = { inherit (config.nixpkgs) localSystem; };
             |                                                    ^
           36|
nixos.tests.containers-imperative.aarch64-linux: error:
       … while calling the 'head' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling the 'deepSeq' builtin
         at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the option `nodes.machine.virtualisation.qemu.options':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/virtualisation/qemu-vm.nix':

       … while evaluating the option `nodes.machine.virtualisation.additionalPaths':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/containers-imperative.nix':

       … while evaluating the module argument `pkgs' in "/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/modules/services/hardware/bluetooth.nix":

       … while evaluating the option `nixpkgs.localSystem':

       … while evaluating definitions from `/nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/containers-imperative.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'localSystem' missing
       at /nix/store/fbg634nk478h8hjgfrzfa8q3sy8rk5wl-source/nixos/tests/containers-imperative.nix:35:52:
           34|             modules = lib.singleton {
           35|               nixpkgs = { inherit (config.nixpkgs) localSystem; };
             |                                                    ^
           36|
 at /nix/store/alr2c0g777fq0gxshg6zmrqgbphii8da-hydra-perl-deps/lib/perl5/site_perl/5.40.0/Catalyst/Model/DBIC/Schema.pm line 526
```
