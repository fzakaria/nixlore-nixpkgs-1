From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stylelint: modernized derivation and formatted via nixfmt-rfc-style - Removed `rec` - Removed `with lib;`
Date: Sun, 22 Sep 2024 14:25:11 +0000
Message-ID: <343730.patch.96efb535271c@nixpkgs.nixlore.dev>
In-Reply-To: <343730@nixpkgs.nixlore.dev>
References: <343730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343730/commits/96efb535271cab23360f9aa55e129bfc3ba85f2b
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/stylelint/default.nix      | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/analysis/stylelint/default.nix b/pkgs/development/tools/analysis/stylelint/default.nix
index 6525d524c736..ddf631ff8de5 100644
--- a/pkgs/development/tools/analysis/stylelint/default.nix
+++ b/pkgs/development/tools/analysis/stylelint/default.nix
@@ -1,8 +1,15 @@
-{ buildNpmPackage, fetchFromGitHub, lib }:
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+}:
 
-buildNpmPackage rec {
-  pname = "stylelint";
+let
   version = "16.9.0";
+in
+buildNpmPackage {
+  pname = "stylelint";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "stylelint";
@@ -15,11 +22,11 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
-  meta = with lib; {
+  meta = {
     description = "Mighty CSS linter that helps you avoid errors and enforce conventions";
     mainProgram = "stylelint";
     homepage = "https://stylelint.io";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
   };
 }
