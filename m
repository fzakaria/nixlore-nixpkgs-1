From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-vfs0090
Date: Thu, 03 Apr 2025 20:33:45 +0000
Message-ID: <390101.c2776858018@nixpkgs.nixlore.dev>
In-Reply-To: <390101@nixpkgs.nixlore.dev>
References: <390101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390101#issuecomment-2776858018
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your continued help, I think I'm at the final stretch but unsure of where to go from here. I've basically just cloned that repo I linked and changed my flake input to the flake on my local machine. I did try many different ways of adding in that overlay but I might just be getting the syntax wrong. Here's the relevant part of the flake: 

```
      fixups = [
        (final: prev: {
          # can be removed when https://github.com/NixOS/nixpkgs/pull/389711 is merged
          libfprint = prev.libfprint.overrideAttrs (oldAttrs: {
            buildInputs = oldAttrs.buildInputs ++ [ prev.nss ];
          });
        })
        (final: prev: {
          libfprint-2-tod1-vfs0090 =
            (prev.libfprint-2-tod1-vfs0090.override {
              libfprint-tod = prev.libfprint-tod.overrideAttrs (old: rec {
                version = "1.90.7+git20210222+tod1";
                src = old.src.overrideAttrs {
                  rev = "v${version}";
                  outputHash = "0cj7iy5799pchyzqqncpkhibkq012g3bdpn18pfb19nm43svhn4j";
                  outputHashAlgo = "sha256";
                };
                buildInputs = (old.buildInputs or [ ]) ++ [ final.nss ];
                mesonFlags = [
                  "-Ddrivers=all"
                  "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
                ];
              });
            }).overrideAttrs
              { meta.broken = false; };
        })
      ];
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        overlays = [ fixups ];
      };
```

After trying to rebuild my system, I get this: 

```
warning: Git tree '/home/aegis/.dotfiles' is dirty
building the system configuration...
warning: Git tree '/home/aegis/.dotfiles' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/modules.nix:1083:7:
         1082|     // {
         1083|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1084|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/nixos/modules/system/activation/activatable-system
.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."systemd/system".source':

       … while evaluating the option `systemd.units."fprintd.service".text':

       … while evaluating definitions from `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.fprintd.environment':

       … while evaluating definitions from `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/nixos/modules/services/security/fprintd.nix':

       … while evaluating the option `services.fprintd.tod.driver':

       … while evaluating definitions from `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/flake.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: All overlays passed to nixpkgs must be functions.

```
This error makes me confused because I'm passing in two overlays in a set and those are both functions. Any and all help is greatly appreciated
