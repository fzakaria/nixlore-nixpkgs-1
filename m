From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: allows overriding the default defconfig file
Date: Thu, 13 Feb 2025 07:57:16 +0000
Message-ID: <380281.c2655789142@nixpkgs.nixlore.dev>
In-Reply-To: <380281@nixpkgs.nixlore.dev>
References: <380281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380281#issuecomment-2655789142
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Click to toggle contents of `code`
```nix
{
  lib,
  linux_6_12,
  fetchurl,
  ...
}:
let

  kernelPatches =
    let
      kversion = "6.12";
      cachy-patch = name: hash: {
        inherit name;
        patch = fetchurl {
          inherit hash;
          url =
            "https://raw.githubusercontent.com"
            + "/CachyOS/kernel-patches/refs/heads/master"
            + "/${kversion}/${name}.patch";
        };
      };
    in
    [
      {
        name = "asus";
        patch = fetchurl {
          url = "https://gitlab.com/asus-linux/fedora-kernel/-/raw/rog-6.12/asus-patch-series.patch?ref_type=heads";
          hash = "sha256-r2JJRbmyUqBaO0nVxTIgZFi7mYsNmvrkMNJYQ1PS6eA=";
        };
      }
      {
        name = "Native CPU optimizations";
        patch = fetchurl {
          url =
            "https://raw.githubusercontent.com"
            + "/graysky2/kernel_compiler_patch"
            + "/master/lite-more-x86-64-ISA-levels-for-kernel-6.8-rc4+.patch";
          hash = "sha256-pgRWR/Aw8mhrLEIHVWmkDKmDP1WdzSzevQGxlk5ziM0=";
        };
      }

      (cachy-patch "0002-bbr3" "sha256-u3l1FRgHgQhxSUnI65X7C7NKZlMgmcu70T0gwX7awu4=")
      #(cachy-patch "0008-fixes" "sha256-PdWZdZpVwfDJ2EjMdXjs9cZCGg8s1Rn+cqvWcFP4AFA=")
      (cachy-patch "0006-perf-per-core" "sha256-b3wJDcLSLnwk4Kjp8+QV4gYX4vvjlQQZ9J6Pp58dz3w=")
      (cachy-patch "0008-zstd" "sha256-e/pnBzRG5Fse9AEms09IayfInFY9fph4uynGbPavgFc=")
    ];
in
linux_6_12.override {
  inherit kernelPatches;
  ignoreConfigErrors = true;
  autoModules = false;
  enableCommonConfig = false;
  structuredExtraConfig = with lib.kernel; {
    ASUS_ARMOURY = module;
    ASUS_WMI = module;
    MZEN3 = yes;
  };
}

```
This kernel generate a configfile with ARMOURY enabled
Note ASUS_WMI is required since ASUS_ARMOURY depend on it.
In case any dependency of ASUS_WMI  is missing , you should add it manualy to  structuredExtraConfig.
Luckly, specifying ASUS_WMI = module is  enough by default defconfig.

Finaly, You dont need this patch to fix this problem.

@cch000
