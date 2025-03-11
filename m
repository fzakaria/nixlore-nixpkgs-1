From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/startx: try to improve UX
Date: Tue, 11 Mar 2025 22:05:48 +0000
Message-ID: <388789.c2715808787@nixpkgs.nixlore.dev>
In-Reply-To: <388789@nixpkgs.nixlore.dev>
References: <388789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388789#issuecomment-2715808787
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to evaluate with `generateScript = false` (the default):
```
error:
       … while calling the 'head' builtin
         at /nix/store/8r2xs1kccx7kk1kmgi24kivfjxx67gl7-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/8r2xs1kccx7kk1kmgi24kivfjxx67gl7-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/8r2xs1kccx7kk1kmgi24kivfjxx67gl7-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/8r2xs1kccx7kk1kmgi24kivfjxx67gl7-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/8r2xs1kccx7kk1kmgi24kivfjxx67gl7-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/8r2xs1kccx7kk1kmgi24kivfjxx67gl7-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."X11/xinit/xinitrc".source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `environment.etc."X11/xinit/xinitrc".source' was accessed but has no value defined. Try setting the option.
```

Output from:
```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/e1c30820858c767d1c77d0e24472b9424b2103ed";

  outputs = { self, nixpkgs }: {

    nixosConfigurations.container = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules =
        [
          ({ pkgs, ... }: {
            boot.isContainer = true;
            services.xserver = {
              enable = true;
              displayManager.startx.enable = true;
            };
          })
        ];
    };
  };
}
