From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] libwacom: move tests to passthru.tests
Date: Mon, 12 Aug 2024 20:02:05 +0000
Message-ID: <334218.patch.1bf99ab6f564@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/1bf99ab6f56481f0fe4032695009ccd3123c8980
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom/package.nix | 48 ++++++++++++++++++----------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index e17601179e72..3ee4267caee0 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -13,6 +13,17 @@
   valgrind,
 }:
 
+let
+  testsDisabled = "-Dtests=disabled";
+  testsEnabled = "-Dtests=enabled";
+  replaceDisabledWithEnabled =
+    flag:
+    lib.replaceStrings [
+      testsDisabled
+      testsEnabled
+    ] flag;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwacom";
   version = "2.12.2";
@@ -47,27 +58,30 @@ stdenv.mkDerivation (finalAttrs: {
     libgudev
   ];
 
-  doCheck =
-    stdenv.hostPlatform == stdenv.buildPlatform
-    && lib.meta.availableOn stdenv.hostPlatform valgrind
-    && !stdenv.hostPlatform.isPower # one test times out
-  ;
-
+  # Tests are in the `tests` pass-through derivation.
+  # See https://github.com/NixOS/nixpkgs/issues/328140
+  doCheck = false;
   mesonFlags = [
-    "-Dtests=${if finalAttrs.finalPackage.doCheck then "enabled" else "disabled"}"
+    testsDisabled
     "--sysconfdir=/etc"
   ];
 
-  nativeCheckInputs = [
-    valgrind
-    (python3.withPackages (
-      ps: with ps; [
-        ps.libevdev
-        pytest
-        pyudev
-      ]
-    ))
-  ];
+  passthru = {
+    tests = finalAttrs.finalPackage.overrideAttrs (prevAttrs: {
+      doCheck = true;
+
+      mesonFlags = map replaceDisabledWithEnabled prevAttrs.mesonFlags;
+
+      nativeCheckInputs = [
+        valgrind
+        (python3.withPackages (ps: [
+          ps.libevdev
+          ps.pytest
+          ps.pyudev
+        ]))
+      ];
+    });
+  };
 
   meta = with lib; {
     platforms = platforms.linux;
