From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/types: use isStorePathPrefix in pathWith
Date: Thu, 13 Mar 2025 17:24:16 +0000
Message-ID: <389561.patch.3769e3828bca@nixpkgs.nixlore.dev>
In-Reply-To: <389561@nixpkgs.nixlore.dev>
References: <389561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389561/commits/3769e3828bca8e212eaf3c95d0b1218a80d31754
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the use of content‐addressed derivations.
---
 lib/types.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index cdba500ae07f..4f58dfe545ca 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -15,6 +15,7 @@ let
     isList
     isString
     isStorePath
+    isStorePathPrefix
     throwIf
     toDerivation
     toList
@@ -605,7 +606,7 @@ rec {
 
         check = x:
           let
-            isInStore = builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
+            isInStore = isStorePathPrefix (toString x);
             isAbsolute = builtins.substring 0 1 (toString x) == "/";
             isExpectedType = (
               if inStore == null || inStore then
