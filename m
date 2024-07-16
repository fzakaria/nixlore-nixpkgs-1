From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wkhtmktopdf-bin: 0.12.6-3 -> 0.12.6.1-3
Date: Tue, 16 Jul 2024 12:52:33 +0000
Message-ID: <327641.patch.d8db11eeb6ae@nixpkgs.nixlore.dev>
In-Reply-To: <327641@nixpkgs.nixlore.dev>
References: <327641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327641/commits/d8db11eeb6ae2663b0758d46b98b9d4991749e05
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the latest release before the project was archived.

Removes dependency on openssl_1_1 which is marked as insecure, so this
package should be built by Hydra once again.
---
 .../graphics/wkhtmltopdf-bin/default.nix      | 27 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  4 +--
 2 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
index 29e1d391958f..f63022a9a7c2 100644
--- a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
@@ -5,8 +5,9 @@
 , zlib
 , openssl
 , fetchurl
+, dpkg
 , gcc-unwrapped
-, libjpeg8
+, libjpeg
 , libpng
 , fontconfig
 , stdenv
@@ -39,13 +40,13 @@ let
   };
 
   linuxAttrs = rec {
-    version = "0.12.6-3";
+    version = "0.12.6.1-3";
     src = fetchurl {
-      url = "https://github.com/wkhtmltopdf/packaging/releases/download/${version}/wkhtmltox-${version}.archlinux-x86_64.pkg.tar.xz";
-      sha256 = "sha256-6Ewu8sPRbqvYWj27mBlQYpEN+mb+vKT46ljrdEUxckI=";
+      url = "https://github.com/wkhtmltopdf/packaging/releases/download/${version}/wkhtmltox_${version}.bookworm_amd64.deb";
+      hash = "sha256-mLoNFXtQ028jvQ3t9MCqKMewxQ/NzcVKpba7uoGjlB0=";
     };
 
-    nativeBuildInputs = [ autoPatchelfHook ];
+    nativeBuildInputs = [ dpkg autoPatchelfHook ];
 
     buildInputs = [
       xorg.libXext
@@ -57,16 +58,24 @@ let
 
       (lib.getLib fontconfig)
       (lib.getLib gcc-unwrapped)
-      (lib.getLib libjpeg8)
+      (lib.getLib libjpeg)
       (lib.getLib libpng)
     ];
 
-    unpackPhase = "tar -xf $src";
+    unpackPhase = ''
+      runHook preUnpack
+
+      mkdir pkg
+      dpkg-deb -x $src pkg
+
+      runHook postUnpack
+    '';
 
     installPhase = ''
       runHook preInstall
-      mkdir -p $out
-      cp -r usr/bin usr/include usr/lib usr/share $out/
+
+      cp -r pkg/usr/local $out
+
       runHook postInstall
     '';
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 473de7c58b40..5b964c81d0e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14432,9 +14432,7 @@ with pkgs;
 
   wireguard-go = callPackage ../tools/networking/wireguard-go { };
 
-  wkhtmltopdf-bin = callPackage ../tools/graphics/wkhtmltopdf-bin {
-    openssl = openssl_1_1;
-  };
+  wkhtmltopdf-bin = callPackage ../tools/graphics/wkhtmltopdf-bin { };
 
   wml = callPackage ../development/web/wml { };
 
