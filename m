From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] ubootTools: fix cross-compile
Date: Wed, 18 Oct 2023 07:52:00 +0000
Message-ID: <261775.patch.d91157427270@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775/commits/d91157427270bf72ca95519edef9ad41b4d11eb4
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mkimage tool requires openssl for the host platform.
---
 pkgs/misc/uboot/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 68cc0ad70fe7..4c46c4d490a1 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -70,6 +70,8 @@ let
 
     nativeBuildInputs = [
       ncurses # tools/kwboot
+      libuuid # tools/mkeficapsule
+      gnutls # tools/mkeficapsule
       bc
       bison
       flex
@@ -85,11 +87,7 @@ let
     ];
     depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-    buildInputs = [
-      ncurses # tools/kwboot
-      libuuid # tools/mkeficapsule
-      gnutls # tools/mkeficapsule
-    ];
+    strictDeps = true;
 
     hardeningDisable = [ "all" ];
 
@@ -151,6 +149,13 @@ in {
 
     outputs = [ "out" "man" ];
 
+    buildInputs = [
+      ncurses # tools/kwboot
+      libuuid # tools/mkeficapsule
+      gnutls # tools/mkeficapsule
+      openssl # tools/mkimage
+    ];
+
     postInstall = ''
       installManPage doc/*.1
     '';
