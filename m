From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] libwacom: simplify tests enablement
Date: Mon, 12 Aug 2024 20:02:06 +0000
Message-ID: <334218.patch.bf6088c5bcb0@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/bf6088c5bcb0578183b36def937c55e76c377906
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom/package.nix | 42 ++++++++++------------------
 1 file changed, 14 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index 3ee4267caee0..e74f1614909e 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -13,17 +13,6 @@
   valgrind,
 }:
 
-let
-  testsDisabled = "-Dtests=disabled";
-  testsEnabled = "-Dtests=enabled";
-  replaceDisabledWithEnabled =
-    flag:
-    lib.replaceStrings [
-      testsDisabled
-      testsEnabled
-    ] flag;
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwacom";
   version = "2.12.2";
@@ -58,29 +47,26 @@ stdenv.mkDerivation (finalAttrs: {
     libgudev
   ];
 
-  # Tests are in the `tests` pass-through derivation.
-  # See https://github.com/NixOS/nixpkgs/issues/328140
-  doCheck = false;
   mesonFlags = [
-    testsDisabled
+    (lib.mesonEnable "tests" finalAttrs.doCheck)
     "--sysconfdir=/etc"
   ];
 
-  passthru = {
-    tests = finalAttrs.finalPackage.overrideAttrs (prevAttrs: {
-      doCheck = true;
+  # Tests are in the `tests` pass-through derivation because one of them is flaky, frequently causing build failures.
+  # See https://github.com/NixOS/nixpkgs/issues/328140
+  doCheck = false;
 
-      mesonFlags = map replaceDisabledWithEnabled prevAttrs.mesonFlags;
+  nativeCheckInputs = [
+    valgrind
+    (python3.withPackages (ps: [
+      ps.libevdev
+      ps.pytest
+      ps.pyudev
+    ]))
+  ];
 
-      nativeCheckInputs = [
-        valgrind
-        (python3.withPackages (ps: [
-          ps.libevdev
-          ps.pytest
-          ps.pyudev
-        ]))
-      ];
-    });
+  passthru = {
+    tests = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
   };
 
   meta = with lib; {
