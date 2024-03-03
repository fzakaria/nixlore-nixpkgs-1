From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sun, 03 Mar 2024 12:30:46 +0000
Message-ID: <292667.c1975145194@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1975145194
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's what I was trying to say. I have nixos running with the RK3568 SOC (cm4 soquartz). My Config to get it working looks like so:
```nix
let rkbin = pkgs.fetchFromGitHub {
	owner = "rockchip-linux";
        repo = "rkbin";
        rev = "a2a0b89b6c8c612dca5ed9ed8a68db8a07f68bc0";
        sha256 = "U/jeUsV7bhqMw3BljmO6SI07NCDAd/+sEp3dZnyXeeA=";
  };
 buildPatchedUBoot = { defconfig, BL31, ROCKCHIP_TPL ? "" }: pkgs.buildUBoot {
      inherit defconfig BL31 ROCKCHIP_TPL;
      enableParallelBuilding = true;
      src = pkgs.fetchFromGitHub {
        owner = "u-boot";
        repo = "u-boot";
        rev = "v2024.04-rc3";
        sha256 = "gJd5mVACstzLmUMv9sIR8YMR6neBcARBTUwv8tSAUJ0=";
      };
      version = "v2024.04-rc3-d49fa3d";
      filesToInstall = [ "u-boot-rockchip.bin" ];
      patches = [
        (pkgs.fetchpatch {
          name = "quartz64.patch";
          url = "https://github.com/Kwiboo/u-boot-rockchip/compare/d49fa3defa50c6d3f04acbb52fd486c13c14ab6a...ced42f309e8408d0e471e9b98b467942226667c7.diff";
          sha256 = "/ejaiMmMxfnvvS8Hl4QGZ4fkVGIzdYFWfL1zbqQFnds=";
        })
      ];

      buildInputs = with pkgs.buildPackages; [
        ncurses # tools/kwboot
        libuuid # tools/mkeficapsule
        gnutls # tools/mkeficapsule
        openssl # tools/imagetool
      ];

      nativeBuildInputs = with pkgs.buildPackages; [
        ncurses # tools/kwboot
        bc
        bison
        dtc
        flex
        openssl
        (python3.withPackages (p: [
          p.libfdt
          p.setuptools # for pkg_resources
          p.pyelftools
        ]))
        swig
        which # for scripts/dtc-version.sh
      ];

      makeFlags = [ "CROSS_COMPILE=${pkgs.stdenv.cc.targetPrefix}" ];
      extraMeta = {
        platforms = [ "aarch64-linux" ];
        license = lib.licenses.unfreeRedistributableFirmware;
      };
    };
    uBoot = buildPatchedUBoot {
      defconfig = "soquartz-cm4-rk3566_defconfig";
      BL31 = (rkbin + "/bin/rk35/rk3568_bl31_v1.44.elf");
      ROCKCHIP_TPL = (rkbin + "/bin/rk35/rk3566_ddr_1056MHz_v1.21.bin");
    };
```

**Edit:**

The patch is basically merging the https://github.com/Kwiboo/u-boot-rockchip latest master onto u-boot v2024.04-rc3. (also latest master), but it might not be necessary given that soquartz-cm4-rk3566_defconfig is present in u-boot latest version anyways, I should test that theory.

Quick question: Is Orange Pi 5 Plus something that could be easily added with this PR or Pi 5 and Pi 5 Plus are very different?
