From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flashrom: build with meson
Date: Sun, 28 Jul 2024 05:11:50 +0000
Message-ID: <330581.patch.c6e946b03c11@nixpkgs.nixlore.dev>
In-Reply-To: <330581@nixpkgs.nixlore.dev>
References: <330581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330581/commits/c6e946b03c1165273f3d7387528ef70c88b0a48f
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the 1.4.0 release notes, Meson will be the only supported build
system for future versions.
---
 pkgs/tools/misc/flashrom/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
index 7aca14f80e7b..99bf935cb3fa 100644
--- a/pkgs/tools/misc/flashrom/default.nix
+++ b/pkgs/tools/misc/flashrom/default.nix
@@ -1,12 +1,16 @@
 { fetchurl
 , stdenv
-, installShellFiles
+, bash-completion
+, cmocka
 , lib
 , libftdi1
 , libjaylink
 , libusb1
+, meson
+, ninja
 , pciutils
 , pkg-config
+, sphinx
 , jlinkSupport ? false
 }:
 
@@ -19,9 +23,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-rX7htJI5xvtPj1XjZwb81zFDXbGkvS+rPYDx9yUIzO4=";
   };
 
-  nativeBuildInputs = [ pkg-config installShellFiles ];
-  buildInputs = [ libftdi1 libusb1 ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pciutils ]
+  nativeBuildInputs = [ meson ninja pkg-config sphinx bash-completion ];
+  buildInputs = [ cmocka libftdi1 libusb1 ]
+    ++ lib.optionals (!stdenv.isDarwin) [ pciutils ]
     ++ lib.optional jlinkSupport libjaylink;
 
   postPatch = ''
@@ -29,12 +33,8 @@ stdenv.mkDerivation rec {
       --replace 'GROUP="plugdev"' 'TAG+="uaccess", TAG+="udev-acl"'
   '';
 
-  makeFlags = [ "PREFIX=$(out)" "libinstall" ]
-    ++ lib.optional jlinkSupport "CONFIG_JLINK_SPI=yes"
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [ "CONFIG_INTERNAL_X86=no" "CONFIG_INTERNAL_DMI=no" "CONFIG_RAYER_SPI=no" ];
-
   postInstall = ''
-    install -Dm644 util/flashrom_udev.rules $out/lib/udev/rules.d/flashrom.rules
+    install -Dm644 $NIX_BUILD_TOP/$sourceRoot/util/flashrom_udev.rules $out/lib/udev/rules.d/flashrom.rules
   '';
 
   meta = with lib; {
