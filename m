From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: Add appdirs to propagatedBuildInputs
Date: Wed, 25 Jun 2025 22:32:17 +0000
Message-ID: <412129.c3006430990@nixpkgs.nixlore.dev>
In-Reply-To: <412129@nixpkgs.nixlore.dev>
References: <412129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412129#issuecomment-3006430990
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read my above comment. This only happens when building sufficiently old versions of qmk_firmware. Which includes anything from zsa's fork, so affects those using their products.

Or you can piggyback on my public config for a repro:
We replace the overridden `qmk` in `nativeBuildInputs` [here](https://github.com/tejing1/nixos-config/blob/bd328c3d511efaa76703b74de6acc38aab35fe46/packagesFunc/moonlander-firmware/default.nix#L36-L42) with stock nixpkgs `qmk`, and here's the result:
```
$ nix build --expr 'let myflake = builtins.getFlake "github:tejing1/nixos-config/bd328c3d511efaa76703b74de6acc38aab35fe46"; pkgs = myflake.inputs.nixpkgs.legacyPackages.x86_64-linux; mypkgs = myflake.packages.x86_64-linux; in mypkgs.moonlander-firmware.overrideAttrs (old: { nativeBuildInputs = [ pkgs.qmk ]; })'
error: builder for '/nix/store/zx4d0snv6h0kbcs61la7sxcly5adrlha-moonlander_GLExg-azDrG.c2008634f8996340c7eb8e95d640a20e37228089.bin.drv' failed with exit code 1;
       last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/f4cjfsrcfva6hazf479fxgwrb6izhgia-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Could not find module appdirs!
       >
       > Please run `/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12 -m pip install -r /build/source/requirements.txt` to install required python dependencies.
       > 
       For full logs, run:
         nix log /nix/store/zx4d0snv6h0kbcs61la7sxcly5adrlha-moonlander_GLExg-azDrG.c2008634f8996340c7eb8e95d640a20e37228089.bin.drv
```
