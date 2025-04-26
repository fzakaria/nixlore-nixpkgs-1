From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugins: add installCheckPhase
Date: Sat, 26 Apr 2025 15:13:42 +0000
Message-ID: <402056.patch.579e66c5f1df@nixpkgs.nixlore.dev>
In-Reply-To: <402056@nixpkgs.nixlore.dev>
References: <402056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402056/commits/579e66c5f1dfa91f310b8de3f3d2715df8f85cec
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Phani Rithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/dp/dprint/plugins/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
index 391a23e3e4cb..94dc9db6819c 100644
--- a/pkgs/by-name/dp/dprint/plugins/default.nix
+++ b/pkgs/by-name/dp/dprint/plugins/default.nix
@@ -2,6 +2,8 @@
   lib,
   fetchurl,
   stdenv,
+  dprint,
+  writableTmpDirAsHomeHook,
 }:
 let
   mkDprintPlugin =
@@ -34,6 +36,21 @@ let
         mkdir -p $out
         cp $src $out/plugin.wasm
       '';
+      doInstallCheck = true;
+      nativeInstallCheckInputs = [
+        dprint
+        writableTmpDirAsHomeHook
+      ];
+      # Prevent schema unmatching errors
+      # See https://github.com/NixOS/nixpkgs/pull/369415#issuecomment-2566112144 for detail
+      installCheckPhase = ''
+        runHook preInstallCheck
+
+        mkdir empty && cd empty
+        dprint check --allow-no-files --plugins "$out/plugin.wasm"
+
+        runHook postInstallCheck
+      '';
       passthru = {
         updateScript = ./update-plugins.py;
         inherit initConfig updateUrl;
