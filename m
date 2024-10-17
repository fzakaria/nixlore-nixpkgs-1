From: =?utf-8?q?Sergio_Migu=C3=A9ns_Iglesias?= <sergio@lony.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwlb: add option to set custom config.h
Date: Thu, 17 Oct 2024 20:29:34 +0000
Message-ID: <349363.patch.ef633b9fbe7e@nixpkgs.nixlore.dev>
In-Reply-To: <349363@nixpkgs.nixlore.dev>
References: <349363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349363/commits/ef633b9fbe7e2be3dcade6c0846e49c1666005a3
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlb/package.nix | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
index c01e1f5dad41..7c74f8197925 100644
--- a/pkgs/by-name/dw/dwlb/package.nix
+++ b/pkgs/by-name/dw/dwlb/package.nix
@@ -3,12 +3,17 @@
   lib,
   fetchFromGitHub,
   pkg-config,
+  wayland,
   wayland-scanner,
   wayland-protocols,
   unstableGitUpdater,
   pixman,
   fcft,
-  wayland,
+  writeText,
+  # Boolean flags
+  withCustomConfigH ? (configH != null),
+  # Configurable options
+  configH ? null,
 }:
 
 stdenv.mkDerivation {
@@ -26,10 +31,6 @@ stdenv.mkDerivation {
     pkg-config
   ];
 
-  env = {
-    PREFIX = placeholder "out";
-  };
-
   buildInputs = [
     wayland-scanner
     wayland-protocols
@@ -38,6 +39,26 @@ stdenv.mkDerivation {
     wayland
   ];
 
+  # Allow alternative config.def.h usage. Taken from dwl.nix.
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation configH || builtins.isPath configH then
+          configH
+        else
+          writeText "config.h" configH;
+    in
+    lib.optionalString withCustomConfigH "cp ${configFile} config.h";
+
+  env = {
+    PREFIX = placeholder "out";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
