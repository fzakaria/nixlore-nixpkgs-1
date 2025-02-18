From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] segger-jlink: Change install path to /opt/SEGGER/JLink
Date: Tue, 18 Feb 2025 22:46:50 +0000
Message-ID: <383190.patch.298f8021bac9@nixpkgs.nixlore.dev>
In-Reply-To: <383190@nixpkgs.nixlore.dev>
References: <383190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383190/commits/298f8021bac98e3784e33c25f13495c9f2a393bc
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/segger-jlink/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index a0db9726edcc..ac5ec4c97d8c 100644
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -115,16 +115,16 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/opt
+    mkdir -p $out/opt/SEGGER/JLink
 
     ${lib.optionalString (!headless) ''
-      # Install binaries and runtime files into /opt/
-      mv J* ETC GDBServer Firmwares $out/opt
+      # Install binaries and runtime files into /opt/SEGGER/JLink
+      mv J* ETC GDBServer Firmwares $out/opt/SEGGER/JLink
 
       # Link executables into /bin/
       mkdir -p $out/bin
-      for binr in $out/opt/*Exe; do
-        binrlink=''${binr#"$out/opt/"}
+      for binr in $out/opt/SEGGER/JLink/*Exe; do
+        binrlink=''${binr#"$out/opt/SEGGER/JLink/"}
         ln -s $binr $out/bin/$binrlink
         # Create additional symlinks without "Exe" suffix
         binrlink=''${binrlink/%Exe}
@@ -132,7 +132,7 @@ stdenv.mkDerivation {
       done
 
       # Copy special alias symlinks
-      for slink in $(find $out/opt/. -type l); do
+      for slink in $(find $out/opt/SEGGER/JLink/. -type l); do
         cp -P -n $slink $out/bin || true
         rm $slink
       done
@@ -141,7 +141,7 @@ stdenv.mkDerivation {
     # Install libraries
     install -Dm444 libjlinkarm.so* -t $out/lib
     for libr in $out/lib/libjlinkarm.*; do
-      ln -s $libr $out/opt
+      ln -s $libr $out/opt/SEGGER/JLink
     done
 
     # Install docs and examples
