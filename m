From: "Emily Strunz" <estrunz5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cider-3: add dbus as build input
Date: Tue, 27 May 2025 22:01:44 +0000
Message-ID: <411545.patch.649786490d80@nixpkgs.nixlore.dev>
In-Reply-To: <411545@nixpkgs.nixlore.dev>
References: <411545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411545/commits/649786490d8011bb54930d9630c07eeed8eb06c7
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cider-3: treefmt
---
 pkgs/by-name/ci/cider-3/package.nix | 35 +++++++++++++++++------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ci/cider-3/package.nix b/pkgs/by-name/ci/cider-3/package.nix
index c28be572a4e4..8f547a06ea69 100644
--- a/pkgs/by-name/ci/cider-3/package.nix
+++ b/pkgs/by-name/ci/cider-3/package.nix
@@ -1,11 +1,12 @@
-{ appimageTools
-, dbus
-, lib
-, stdenv
-, stdenvNoCC
-, requireFile
-, makeWrapper
-, undmg
+{
+  appimageTools,
+  dbus,
+  lib,
+  stdenv,
+  stdenvNoCC,
+  requireFile,
+  makeWrapper,
+  undmg,
 }:
 let
   arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x64";
@@ -19,11 +20,13 @@ mkCider rec {
 
   src = requireFile {
     name = "cider-v${version}-${platform}-${arch}.${ext}";
-    sha256 = {
-      aarch64-darwin = "0mg593wc49hng6r3c24ydws9k7ysg8zp1hiwzrckqx1c516cw0d0";
-      x86_64-darwin = "1d559zwzv1f6xlq1v3f2ss7g3vshks837ianh81cl0w35q1hyy97";
-      x86_64-linux = "1rfraf1r1zmp163kn8qg833qxrxmx1m1hycw8q9hc94d0hr62l2x";
-    }.${stdenv.hostPlatform.system};
+    sha256 =
+      {
+        aarch64-darwin = "0mg593wc49hng6r3c24ydws9k7ysg8zp1hiwzrckqx1c516cw0d0";
+        x86_64-darwin = "1d559zwzv1f6xlq1v3f2ss7g3vshks837ianh81cl0w35q1hyy97";
+        x86_64-linux = "1rfraf1r1zmp163kn8qg833qxrxmx1m1hycw8q9hc94d0hr62l2x";
+      }
+      .${stdenv.hostPlatform.system};
 
     url = "https://taproom.cider.sh/downloads";
   };
@@ -81,6 +84,10 @@ mkCider rec {
       l0r3v
       ejstrunz
     ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 }
