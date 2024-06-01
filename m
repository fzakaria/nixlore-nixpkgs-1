From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add aarch64-linux support
Date: Sat, 01 Jun 2024 07:29:13 +0000
Message-ID: <316345.r2092041899@nixpkgs.nixlore.dev>
In-Reply-To: <316345@nixpkgs.nixlore.dev>
References: <316345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316345#pullrequestreview-2092041899
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build and run this, but encountered this error.
```log
$ nix run github:julius-boettger/nixpkgs/gitnuro-aarch64#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.gitnuro
error: builder for '/nix/store/7nms8g9l2r9047v1l3rccr6wqp3024ny-gnome-vfs-aarch64-unknown-linux-gnu-2.24.4.drv' failed with exit code 1;
       last 25 log lines:
       > checking sys/mntctl.h presence... no
       > checking for sys/mntctl.h... no
       > checking sys/vfs.h usability... yes
       > checking sys/vfs.h presence... yes
       > checking for sys/vfs.h... yes
       > checking sys/vmount.h usability... no
       > checking sys/vmount.h presence... no
       > checking for sys/vmount.h... no
       > checking sys/sysctl.h usability... no
       > checking sys/sysctl.h presence... no
       > checking for sys/sysctl.h... no
       > checking fstab.h usability... yes
       > checking fstab.h presence... yes
       > checking for fstab.h... yes
       > checking fnmatch.h usability... yes
       > checking fnmatch.h presence... yes
       > checking for fnmatch.h... yes
       > checking util.h usability... no
       > checking util.h presence... no
       > checking for util.h... no
       > checking sys/sysmacros.h usability... yes
       > checking sys/sysmacros.h presence... yes
       > checking for sys/sysmacros.h... yes
       > checking for gconftool-2... no
       > configure: error: gconftool-2 executable not found in your path - should be installed with GConf
       For full logs, run 'nix log /nix/store/7nms8g9l2r9047v1l3rccr6wqp3024ny-gnome-vfs-aarch64-unknown-linux-gnu-2.24.4.drv'.
error: 1 dependencies of derivation '/nix/store/mg18gl1drc65qwbxgppip5jvm128f5dn-openjdk-aarch64-unknown-linux-gnu-21+35.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5vdl6m3c2pcz9glxzv79dzja2k9wz5i3-gitnuro-aarch64-unknown-linux-gnu-1.3.1.drv' failed to build
```
~~Perhaps it needs `GConf` as build inputs?~~

EDIT: Looks like Ofborg was able to build it successfully.
