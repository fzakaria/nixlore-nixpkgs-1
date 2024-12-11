From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moneydance: apply nixfmt
Date: Wed, 11 Dec 2024 15:43:02 +0000
Message-ID: <364264.patch.8cda7107e465@nixpkgs.nixlore.dev>
In-Reply-To: <364264@nixpkgs.nixlore.dev>
References: <364264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364264/commits/8cda7107e465449513828a173527dfdbd103e78e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31153e09fce1a4e229216867cab5be477c33b1d8)
---
 pkgs/by-name/mo/moneydance/package.nix | 47 ++++++++++++++++----------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
index 636584a20fe0..1e51dae9ae47 100644
--- a/pkgs/by-name/mo/moneydance/package.nix
+++ b/pkgs/by-name/mo/moneydance/package.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchzip, makeWrapper, openjdk23, jvmFlags ? [ ] }:
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  openjdk23,
+  jvmFlags ? [ ],
+}:
 let
   jdk = openjdk23.override {
     enableJavaFX = true;
@@ -24,26 +31,30 @@ stdenv.mkDerivation (finalAttrs: {
   #
   # 1. https://www.gnu.org/software/bash/manual/html_node/Word-Splitting.html
   # 2. https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh
-  installPhase = let
-    finalJvmFlags = [
-      "-client"
-      "--add-modules"
-      "javafx.swing,javafx.controls,javafx.graphics"
-      "-classpath"
-      "${placeholder "out"}/libexec/*"
-    ] ++ jvmFlags ++ [ "Moneydance" ];
-  in ''
-    runHook preInstall
+  installPhase =
+    let
+      finalJvmFlags = [
+        "-client"
+        "--add-modules"
+        "javafx.swing,javafx.controls,javafx.graphics"
+        "-classpath"
+        "${placeholder "out"}/libexec/*"
+      ] ++ jvmFlags ++ [ "Moneydance" ];
+    in
+    ''
+      runHook preInstall
 
-    mkdir -p $out/libexec $out/bin
-    cp -p $src/lib/* $out/libexec/
-    makeWrapper ${jdk}/bin/java $out/bin/moneydance \
-      --add-flags ${lib.escapeShellArg (lib.escapeShellArgs finalJvmFlags)}
+      mkdir -p $out/libexec $out/bin
+      cp -p $src/lib/* $out/libexec/
+      makeWrapper ${jdk}/bin/java $out/bin/moneydance \
+        --add-flags ${lib.escapeShellArg (lib.escapeShellArgs finalJvmFlags)}
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-  passthru = { inherit jdk; };
+  passthru = {
+    inherit jdk;
+  };
 
   meta = {
     homepage = "https://infinitekind.com/moneydance";
