From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jazz2: add updateScript
Date: Fri, 21 Mar 2025 16:25:32 +0000
Message-ID: <391892.patch.e260ad378242@nixpkgs.nixlore.dev>
In-Reply-To: <391892@nixpkgs.nixlore.dev>
References: <391892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391892/commits/e260ad378242549cbbb4d4906d3cef1422c6034b
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jazz2/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
index 75b64b0001ca..2816f966d073 100644
--- a/pkgs/by-name/ja/jazz2/package.nix
+++ b/pkgs/by-name/ja/jazz2/package.nix
@@ -1,6 +1,7 @@
 {
   cmake,
   fetchFromGitHub,
+  gitUpdater,
   jazz2-content,
   lib,
   libopenmpt,
@@ -40,8 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DNCINE_OVERRIDE_CONTENT_PATH=${jazz2-content}"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
+  passthru = {
+    updateScript = gitUpdater { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   meta = with lib; {
