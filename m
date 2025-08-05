From: "ebardie" <ebardie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: aic8800_driver
Date: Tue, 05 Aug 2025 21:40:41 +0000
Message-ID: <342133.c3156733367@nixpkgs.nixlore.dev>
In-Reply-To: <342133@nixpkgs.nixlore.dev>
References: <342133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342133#issuecomment-3156733367
X-GitHub-Login: ebardie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, tonight's progress gets me to the tentative conclusion that the driver won't build against Linux 6.15.3 😢

Running `nix-build -E 'with import <nixpkgs> {}; callPackage /home/jonathan/nix/aic8800.nix {kernel=pkgs.linuxPackages_latest.kernel.dev;}'`  against
```
{ pkgs, lib, stdenv, fetchFromGitHub, kernel ? pkgs.linuxPackages_latest.kernel }:

stdenv.mkDerivation {
  pname = "aic8800";
  version = "0.1";

  src = fetchFromGitHub {
    owner = "radxa-pkg";
    repo = "aic8800";
    rev = "b32d3e84c6e23a367d04752e2b90c589075698be";
    hash = "sha256-5SWlq29qhiNK14/9pkHKX+0WtdRVQOdb7DlQU59QnoY=";
  };

  setSourceRoot = ''
    export sourceRoot=$(pwd)/source/src/USB/driver_fw/drivers/aic8800
  '';

  nativeBuildInputs = kernel.moduleBuildDependencies;

  makeFlags = kernel.makeFlags ++ [
    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "INSTALL_MOD_PATH=$(out)"
    "KBUILD_OUTPUT=."
  ];

  preBuild = "
    sed -i -e'64i\\\\techo \"\${MAKEFLAGS}\"'  -e's#KDIR  =.*#KDIR  ='${kernel.dev}'/lib/modules/'${kernel.modDirVersion}'/build#' Makefile
    cat Makefile
  ";

  buildFlags = [ "modules" ];
  installTargets = [ "modules_install" ];
}
```
results in a log file GitHub won't let me attach here, so I'll quote a bit:
```
aic8800_fdrv/rwnx_main.c:5899:28: error: initialization of 'int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *)' from incompatible pointer type 'int (*)(struct wiphy *, struct cfg80211_chan_def *)' [-Wincompatible-pointer-types]
 5899 |     .set_monitor_channel = rwnx_cfg80211_set_monitor_channel,
      |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
aic8800_fdrv/rwnx_main.c:5899:28: note: (near initialization for 'rwnx_cfg80211_ops.set_monitor_channel')
aic8800_fdrv/rwnx_main.c:5912:30: error: initialization of 'int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *, u32,  int)' {aka 'int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *, unsigned int,  int)'} from incompatible pointer type 'int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *, u32)' {aka 'int (*)(struct wiphy *, struct net_device *, struct cfg80211_chan_def *, unsigned int)'} [-Wincompatible-pointer-types]
 5912 |     .start_radar_detection = rwnx_cfg80211_start_radar_detection,
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
and:
```
In file included from /nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/include/linux/module.h:22,
                 from aic8800_fdrv/rwnx_main.c:13:
aic8800_fdrv/rwnx_main.c:8824:18: error: expected ',' or ';' before 'VFS_internal_I_am_really_a_filesystem_and_am_NOT_a_driver'
 8824 | MODULE_IMPORT_NS(VFS_internal_I_am_really_a_filesystem_and_am_NOT_a_driver);
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
which look to me at first glance like the kernel's had the temerity to change underneath an out-of-tree driver's codebase 🫨
