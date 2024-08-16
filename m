From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] sbcl: remove with statements
Date: Fri, 16 Aug 2024 21:29:38 +0000
Message-ID: <335232.patch.835804ea262f@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/835804ea262ffa13497b0b8a597bface1dc4e7d8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 22 ++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index f52393961665..86c0ddd52fab 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -159,17 +159,17 @@ stdenv.mkDerivation (self: {
     export HOME=$PWD/test-home
   '';
 
-  enableFeatures = with lib;
-    assert assertMsg (self.markRegionGC -> self.threadSupport) "SBCL mark region GC requires thread support";
-    optional self.threadSupport "sb-thread" ++
-    optional self.linkableRuntime "sb-linkable-runtime" ++
-    optional self.coreCompression "sb-core-compression" ++
-    optional stdenv.isAarch32 "arm" ++
-    optional self.markRegionGC "mark-region-gc";
-
-  disableFeatures = with lib;
-    optional (!self.threadSupport) "sb-thread" ++
-    optionals self.disableImmobileSpace [ "immobile-space" "immobile-code" "compact-instance-header" ];
+  enableFeatures =
+    assert lib.assertMsg (self.markRegionGC -> self.threadSupport) "SBCL mark region GC requires thread support";
+    lib.optional self.threadSupport "sb-thread" ++
+    lib.optional self.linkableRuntime "sb-linkable-runtime" ++
+    lib.optional self.coreCompression "sb-core-compression" ++
+    lib.optional stdenv.isAarch32 "arm" ++
+    lib.optional self.markRegionGC "mark-region-gc";
+
+  disableFeatures =
+    lib.optional (!self.threadSupport) "sb-thread" ++
+    lib.optionals self.disableImmobileSpace [ "immobile-space" "immobile-code" "compact-instance-header" ];
 
   buildArgs = [
     "--prefix=$out"
