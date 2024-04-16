From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] c3c: add version check
Date: Tue, 16 Apr 2024 02:37:52 +0000
Message-ID: <304409.patch.e44f0528f422@nixpkgs.nixlore.dev>
In-Reply-To: <304409@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409/commits/e44f0528f422979c4877620f29cb155b477a618c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/c3c/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
index d394ecbc4c21..440fe155b39b 100644
--- a/pkgs/development/compilers/c3c/default.nix
+++ b/pkgs/development/compilers/c3c/default.nix
@@ -7,6 +7,7 @@
 , libxml2
 , libffi
 , xar
+, testers
 }:
 
 llvmPackages.stdenv.mkDerivation rec {
@@ -50,6 +51,12 @@ llvmPackages.stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = c3c;
+    };
+  };
+
   meta = with lib; {
     description = "Compiler for the C3 language";
     homepage = "https://github.com/c3lang/c3c";
