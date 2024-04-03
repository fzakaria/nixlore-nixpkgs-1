From: "nyadiia" <nyadiia@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] mplab-x: attempt at udev
Date: Wed, 03 Apr 2024 18:30:35 +0000
Message-ID: <301317.patch.e2e0d53ec12b@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/e2e0d53ec12b8c2e79c0b1229e65ca4962782dce
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mplab-x-unwrapped/package.nix | 3 ++-
 pkgs/by-name/mp/mplab-x/package.nix           | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mplab-x-unwrapped/package.nix b/pkgs/by-name/mp/mplab-x-unwrapped/package.nix
index cdbaf799db0d..2afb5069e4f0 100644
--- a/pkgs/by-name/mp/mplab-x-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mplab-x-unwrapped/package.nix
@@ -58,9 +58,10 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/etc $out/usr/share
+    mkdir -p $out/etc $out/usr/share $out/lib/udev/
     cp -r chroot/etc/.mplab_ide $out/etc/
     cp -r chroot/etc/udev $out/etc/
+    cp -r chroot/etc/udev/rules.d $out/lib/udev/
     cp -r chroot/usr/share/applications chroot/usr/share/icons $out/usr/share/
     cp -r chroot/opt $out/
     # cp -r chroot/usr/lib/udev
diff --git a/pkgs/by-name/mp/mplab-x/package.nix b/pkgs/by-name/mp/mplab-x/package.nix
index d57bb33c24a7..a2387a175d8b 100644
--- a/pkgs/by-name/mp/mplab-x/package.nix
+++ b/pkgs/by-name/mp/mplab-x/package.nix
@@ -13,6 +13,7 @@
 , glibc
 , gtk2
 , gtk3
+, gtk-engine-murrine
 , libdrm
 , libxkbcommon
 , libusb1
@@ -47,6 +48,7 @@ let
       glibc
       gtk2
       gtk3
+      gtk-engine-murrine
       libdrm
       libxkbcommon
       libxslt
@@ -88,6 +90,7 @@ let
       mkdir -p "$rt/overlay/opt/microchip"
       rsync -rlp ${fhsEnv.fhsenv}/             "$rt/overlay/"
       rsync -rlp ${mplab-x-unwrapped}/etc/     "$rt/overlay/etc/"
+      rsync -rlp ${mplab-x-unwrapped}/lib/udev "$rt/overlay/lib/udev/"
       ln -s "$HOME"                            "$rt/overlay/root"
       for f in ${mplab-x-unwrapped}/opt/microchip/*; do
         ln -s "$f" "$rt/overlay/opt/microchip/"
