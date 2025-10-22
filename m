From: "Iceburgino" <Iceburgino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Wed, 22 Oct 2025 23:20:52 +0000
Message-ID: <421549.c3434509604@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3434509604
X-GitHub-Login: Iceburgino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the recent update, this breaks build for me:
```
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/5g1px1rk3l1kichqrlll18d3q5xx5b4p-nixos/nixos/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/5g1px1rk3l1kichqrlll18d3q5xx5b4p-nixos/nixos/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/5g1px1rk3l1kichqrlll18d3q5xx5b4p-nixos/nixos/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - The 'virtualisation.libvirtd.qemu.ovmf' submodule has been removed. All OVMF images distributed with QEMU are now available by default.
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
Even if I remove the OVMF entry I previously had:
```nix
ovmf = {
          enable = true;
          packages = [
            (pkgs.OVMF.override {
              secureBoot = true;
              tpmSupport = true;
            }).fd
          ];
        };
```
What's the current course of action for unstable users? Can we do something to go around this error?
