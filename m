From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-nix.nix
Date: Mon, 25 Mar 2024 21:11:10 +0000
Message-ID: <299015.patch.aee30a95b462@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015/commits/aee30a95b462a2e5ed410519d678871f9581c314
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix     | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2a877a4478ef..914ad5e06c6e 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -29,9 +29,38 @@
 
 let
   inherit (pkgs) lib;
-in
 
-with haskellLib;
+  inherit (haskellLib)
+    addBuildDepend
+    addBuildDepends
+    addBuildTool
+    addBuildTools
+    addExtraLibraries
+    addExtraLibrary
+    addPkgconfigDepend
+    addTestToolDepend
+    addTestToolDepends
+    appendConfigureFlag
+    appendConfigureFlags
+    appendPatch
+    disableCabalFlag
+    disableHardening
+    disableSharedExecutables
+    doCheck
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontCheckIf
+    enableCabalFlag
+    enableSeparateBinOutput
+    enableSharedExecutables
+    generateOptparseApplicativeCompletions
+    justStaticExecutables
+    markBroken
+    overrideCabal
+    overrideSrc
+    ;
+in
 
 # All of the overrides in this set should look like:
 #
