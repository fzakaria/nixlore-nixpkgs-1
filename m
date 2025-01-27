From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] ffado: unpin python311
Date: Mon, 27 Jan 2025 09:03:58 +0000
Message-ID: <377253.patch.8ed4a0d4d28d@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/8ed4a0d4d28d03f2fb69d17c40860c28292e187a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ffado/default.nix | 30 ++++++++++++------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index c34d964eeb47..9f41411b2ab6 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -12,7 +12,7 @@
   libraw1394,
   libxmlxx3,
   pkg-config,
-  python311,
+  python3,
   scons,
   which,
   withMixer ? false,
@@ -20,16 +20,19 @@
 }:
 
 let
-  python =
-    if withMixer then
-      python311.withPackages (
-        pkgs: with pkgs; [
-          pyqt5
-          dbus-python
-        ]
-      )
-    else
-      python311;
+  python = python3.withPackages (
+    pkgs:
+    with pkgs;
+    (
+      [
+        distutils
+      ]
+      ++ lib.optionals withMixer [
+        pyqt5
+        dbus-python
+      ]
+    )
+  );
 in
 stdenv.mkDerivation rec {
   pname = "ffado";
@@ -67,10 +70,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs =
     [
-      (scons.override {
-        # SConstruct script depends on distutils removed in Python 3.12
-        python3Packages = python311.pythonOnBuildForHost.pkgs;
-      })
+      scons
       pkg-config
       which
     ]
