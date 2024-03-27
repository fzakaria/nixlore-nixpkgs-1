From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.concatMapAttrs: Use zipAttrsWith
Date: Wed, 27 Mar 2024 00:41:22 +0000
Message-ID: <299345.patch.9ecd1702c20c@nixpkgs.nixlore.dev>
In-Reply-To: <299345@nixpkgs.nixlore.dev>
References: <299345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299345/commits/9ecd1702c20c63186bbff00a153dd9c225b2ea71
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No more n² intermediate attrsets
---
 lib/attrsets.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index de5968b95348..8c4abaf2a2a9 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -7,7 +7,7 @@ let
   inherit (builtins) head length;
   inherit (lib.trivial) mergeAttrs warn;
   inherit (lib.strings) concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName;
-  inherit (lib.lists) foldr foldl' concatMap elemAt all partition groupBy take foldl;
+  inherit (lib.lists) foldr foldl' concatMap elemAt all last partition groupBy take foldl zipAttrsWith;
 in
 
 rec {
@@ -358,11 +358,7 @@ rec {
     :::
   */
   concatMapAttrs = f: v:
-    foldl' mergeAttrs { }
-      (attrValues
-        (mapAttrs f v)
-      );
-
+    zipAttrsWith (name: values: last values) (mapAttrsToList f v);
 
   /**
     Update or set specific paths of an attribute set.
