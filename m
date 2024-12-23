From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cpptrace: use nix-update-script
Date: Mon, 23 Dec 2024 11:23:00 +0000
Message-ID: <367612.patch.2b7a992cfdc1@nixpkgs.nixlore.dev>
In-Reply-To: <367612@nixpkgs.nixlore.dev>
References: <367612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367612/commits/2b7a992cfdc1c0f17175a563f94202f4e428a70a
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpptrace/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cp/cpptrace/package.nix b/pkgs/by-name/cp/cpptrace/package.nix
index fe198a56077c..b94164b72fed 100644
--- a/pkgs/by-name/cp/cpptrace/package.nix
+++ b/pkgs/by-name/cp/cpptrace/package.nix
@@ -8,6 +8,7 @@
   gtest,
   callPackage,
   zstd,
+  nix-update-script,
   static ? stdenv.hostPlatform.isStatic,
 }:
 
@@ -43,10 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
   # Unit tests are flaky and hard to get right.
   doCheck = false;
 
-  passthru.tests = {
-    findpackage-integration = callPackage ./findpackage-integration.nix {
-      src = "${finalAttrs.src}/test/findpackage-integration";
-      checkOutput = finalAttrs.finalPackage.doCheck;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      findpackage-integration = callPackage ./findpackage-integration.nix {
+        src = "${finalAttrs.src}/test/findpackage-integration";
+        checkOutput = finalAttrs.finalPackage.doCheck;
+      };
     };
   };
 
