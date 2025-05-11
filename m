From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: add withSystemd option
Date: Sun, 11 May 2025 09:14:12 +0000
Message-ID: <406118.patch.e64161d3caa3@nixpkgs.nixlore.dev>
In-Reply-To: <406118@nixpkgs.nixlore.dev>
References: <406118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406118/commits/e64161d3caa359211a7f8b4556e8224cd853c744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/generic.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 3360b2cc7319..527ee08512ab 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -35,6 +35,7 @@ let
       kernel ? null,
       kernelModuleMakeFlags ? [ ],
       enablePython ? true,
+      withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
       ...
     }@outerArgs:
 
@@ -123,13 +124,15 @@ let
           substituteInPlace ./udev/vdev_id \
             --replace-fail "PATH=/bin:/sbin:/usr/bin:/usr/sbin" \
              "PATH=${
-               makeBinPath [
-                 coreutils
-                 gawk
-                 gnused
-                 gnugrep
-                 systemd
-               ]
+               makeBinPath (
+                 [
+                   coreutils
+                   gawk
+                   gnused
+                   gnugrep
+                 ]
+                 ++ optional withSystemd systemd
+               )
              }"
 
           substituteInPlace ./config/zfs-build.m4 \
@@ -183,9 +186,9 @@ let
           "--libexecdir=$(out)/libexec"
           "--sysconfdir=/etc"
           "--localstatedir=/var"
-          "--enable-systemd"
           "--enable-pam"
         ]
+        ++ optional withSystemd "--enable-systemd"
         ++ optionals buildKernel (
           [
             "--with-linux=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
@@ -225,7 +228,7 @@ let
           mkdir -p "$out/nix-support"
           echo "${util-linux}" >> "$out/nix-support/extra-refs"
         ''
-        + optionalString buildUser ''
+        + optionalString (buildUser && withSystemd) ''
           # Remove provided services as they are buggy
           rm $out/etc/systemd/system/zfs-import-*.service
 
@@ -236,7 +239,8 @@ let
              sed -i '/zfs-import-scan.service/d' $i
              substituteInPlace $i --replace-warn "zfs-import-cache.service" "zfs-import.target"
           done
-
+        ''
+        + optionalString buildUser ''
           # Remove tests because they add a runtime dependency on gcc
           rm -rf $out/share/zfs/zfs-tests
         '';
