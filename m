From: "Jonathan Conder" <jono.conder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] lvm2: fix libdevmapper SONAME when onlyLib is on
Date: Sun, 23 Mar 2025 17:59:18 +0000
Message-ID: <392466.patch.2bb4a6855c73@nixpkgs.nixlore.dev>
In-Reply-To: <392466@nixpkgs.nixlore.dev>
References: <392466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392466/commits/2bb4a6855c739d55e632b5ba9866e9c5601bad83
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building cryptsetup with onlyLib on leads to linker errors, because the
SONAME of libdevmapper includes a version number, and the library is
installed without one.

This patch fixes that by delegating more of the install to make. That
uncovered another issue, where invalid placeholder strings were being
passed to the build, so I fixed that as well.

Tested on x86_64-linux by building .#cryptsetup, which succeeds. The
shared libraries are identical, but the new one is now a symlink to
libdevmapper.so.1.02. The store paths in the pkgconfig file also changed
(as expected).

After building .#pkgsStatic.cryptsetup, the only difference are the
paths in pkgconfig file (one of which was a placeholder anyway).

(cherry picked from commit 98fea10888ea511f5cc589a8fd980531abff88e0)
---
 pkgs/os-specific/linux/lvm2/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index b690a19de29f..ad6fb19c1a78 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     "--with-default-run-dir=/run/lvm"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
     "--with-systemd-run=/run/current-system/systemd/bin/systemd-run"
-  ] ++ lib.optionals (!enableCmdlib) [
+  ] ++ lib.optionals (!enableCmdlib && !onlyLib) [
     "--bindir=${placeholder "bin"}/bin"
     "--sbindir=${placeholder "bin"}/bin"
     "--libdir=${placeholder "lib"}/lib"
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = lib.optionalString onlyLib ''
-    install -D -t $out/lib libdm/ioctl/libdevmapper.${if stdenv.hostPlatform.isStatic then "a" else "so"}
+    make -C libdm install_${if stdenv.hostPlatform.isStatic then "static" else "dynamic"}
     make -C libdm install_include
     make -C libdm install_pkgconfig
   '';
