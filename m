From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lz4: add tests
Date: Sun, 09 Jun 2024 12:03:54 +0000
Message-ID: <318512.patch.216e8c8ce764@nixpkgs.nixlore.dev>
In-Reply-To: <318512@nixpkgs.nixlore.dev>
References: <318512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318512/commits/216e8c8ce7641d5880f1987109f8059d88e56f43
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/compression/lz4/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 5eac9b4b102f..a2069c4fb64f 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch, cmake
-, valgrind
+, valgrind, testers
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false; # tests take a very long time
   checkTarget = "test";
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "liblz4" ];
+    };
+  };
+
   meta = with lib; {
     description = "Extremely fast compression algorithm";
     longDescription = ''
@@ -49,5 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://lz4.github.io/lz4/";
     license = with licenses; [ bsd2 gpl2Plus ];
     platforms = platforms.all;
+    mainProgram = "lz4";
   };
 })
