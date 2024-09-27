From: "nagymathev" <nagymathev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tuxedo drivers module
Date: Fri, 27 Sep 2024 11:16:37 +0000
Message-ID: <343483.c2379040334@nixpkgs.nixlore.dev>
In-Reply-To: <343483@nixpkgs.nixlore.dev>
References: <343483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343483#issuecomment-2379040334
X-GitHub-Login: nagymathev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm trying this on a Tuxedo Stellaris 16, but getting an odd error message, not sure why `tuxedo-drivers` is missing when I've imported it:

```nix
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixos-system-stellaris-24.11.20240923.30439d9'
         whose name attribute is located at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-stellaris-24.11.20240923.30439d9'

         at /nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source/nixos/modules/system/activation/top-level.nix:53:5:

           52|     passAsFile = [ "extraDependencies" ];
           53|     buildCommand = systemBuilder;
             |     ^
           54|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'tuxedo-drivers' missing

       at /nix/store/7fq4hb2hdirbk8kb3s905m9hfjw5r218-source/nixos/modules/hardware/tuxedo-drivers.nix:4:20:

            3|   cfg = config.hardware.tuxedo-drivers;
            4|   tuxedo-drivers = config.boot.kernelPackages.tuxedo-drivers;
             |                    ^
            5| in
error: Recipe `switch` failed on line 7 with exit code 1
```
The following is what I've done:
```nix
  disabledModules = [
    "hardware/tuxedo-keyboard.nix"
    "services/hardware/tuxedo-rs.nix"
  ];

  imports = [
    "${inputs.tuxedo}/nixos/modules/hardware/tuxedo-drivers.nix"
    "${inputs.tuxedo}/nixos/modules/services/hardware/tuxedo-rs.nix"
  ];

  hardware.tuxedo-drivers.enable = true;
  hardware.tuxedo-rs.enable = true;
  hardware.tuxedo-rs.tailor-gui.enable = true;


  boot = {
    kernelPackages = pkgs.linuxKernel.packages.linux_latest.extend (final: prev: {
      tuxedo-drivers = inputs.tuxedo.legacyPackages.x86_64-linux.linuxKernel.packages.linux_latest.tuxedo-drivers;
    });
  };
```
`inputs.tuxedo` points to this commit.

Any ideas?
