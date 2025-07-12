From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.getExe': return store path if second argument is null
Date: Sat, 12 Jul 2025 10:42:03 +0000
Message-ID: <424558.patch.f6c4e99a1a3a@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558/commits/f6c4e99a1a3a1849aacd116fa5d24d7c16226992
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix                       | 13 ++++++++-----
 pkgs/stdenv/generic/check-meta.nix |  3 ++-
 pkgs/stdenv/generic/meta-types.nix | 11 +++++++++++
 3 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index ee234d94489b..81a63f2aa1d7 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -479,9 +479,12 @@ rec {
     x: y:
     assert assertMsg (isDerivation x)
       "lib.meta.getExe': The first argument is of type ${typeOf x}, but it should be a derivation instead.";
-    assert assertMsg (isString y)
-      "lib.meta.getExe': The second argument is of type ${typeOf y}, but it should be a string instead.";
-    assert assertMsg (match ".*/.*" y == null)
-      "lib.meta.getExe': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the executable instead.";
-    "${getBin x}/bin/${y}";
+    if isNull y then
+      "${getBin x}"
+    else
+      assert assertMsg (isString y)
+        "lib.meta.getExe': The second argument is of type ${typeOf y}, but it should be a string instead.";
+      assert assertMsg (match ".*/.*" y == null)
+        "lib.meta.getExe': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the executable instead.";
+      "${getBin x}/bin/${y}";
 }
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index adff97a26914..7791950efef2 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -347,6 +347,7 @@ let
         any
         listOf
         bool
+        nullOr
         ;
       platforms = listOf (union [
         str
@@ -356,7 +357,7 @@ let
     {
       # These keys are documented
       description = str;
-      mainProgram = str;
+      mainProgram = nullOr str;
       longDescription = str;
       branch = str;
       homepage = union [
diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
index a51ae2b12711..156aee9f90ab 100644
--- a/pkgs/stdenv/generic/meta-types.nix
+++ b/pkgs/stdenv/generic/meta-types.nix
@@ -58,6 +58,17 @@ lib.fix (self: {
     verify = isList;
   };
 
+  nullOr =
+    t:
+    assert isTypeDef t;
+    let
+      inherit (t) verify;
+    in
+    {
+      name = "nullOr<${t.name}>";
+      verify = v: isNull v || verify v;
+    };
+
   attrsOf =
     t:
     assert isTypeDef t;
