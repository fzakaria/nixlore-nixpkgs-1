From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: add withSystemd option
Date: Sun, 11 May 2025 07:39:59 +0000
Message-ID: <406099.patch.4d9a63cbb0d3@nixpkgs.nixlore.dev>
In-Reply-To: <406099@nixpkgs.nixlore.dev>
References: <406099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406099/commits/4d9a63cbb0d3696b4d9f96ce37e0ada221572cc1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/generic.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 3360b2cc7319..c12179585810 100644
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
@@ -278,6 +281,7 @@ let
         ) innerArgs;
 
         inherit tests;
+        features = { inherit withSystemd; };
       };
 
       meta = {
