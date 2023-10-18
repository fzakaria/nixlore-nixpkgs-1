From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] uboot: add passthru.tests
Date: Wed, 18 Oct 2023 07:51:56 +0000
Message-ID: <261775.patch.aa07843a7c0c@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775/commits/aa07843a7c0c4bcacb7b434512f515812f1cd4e5
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index d47deae68542..edef186b29bc 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -12,6 +12,7 @@
 , libuuid
 , meson-tools
 , ncurses
+, nixosTests
 , openssl
 , swig
 , which
@@ -40,6 +41,7 @@ let
   , extraPatches ? []
   , extraMakeFlags ? []
   , extraMeta ? {}
+  , passthru ? {}
   , ... } @ args: stdenv.mkDerivation ({
     pname = "uboot-${defconfig}";
 
@@ -126,12 +128,15 @@ let
 
     dontStrip = true;
 
+    inherit passthru;
+
     meta = with lib; {
       homepage = "https://www.denx.de/wiki/U-Boot/";
       description = "Boot loader for embedded systems";
       license = licenses.gpl2;
       maintainers = with maintainers; [ bartsch dezgeg samueldr lopsided98 ];
     } // extraMeta;
+
   } // removeAttrs args [ "extraMeta" ]));
 in {
   inherit buildUBoot;
@@ -446,6 +451,7 @@ in {
       CONFIG_USB_EHCI_GENERIC=y
       CONFIG_USB_XHCI_HCD=y
     '';
+    passthru.tests = nixosTests.uboot;
     extraMeta.platforms = [ "i686-linux" "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
   };
