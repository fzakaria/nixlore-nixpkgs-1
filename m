From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] fetchgitiles: add tag argument
Date: Fri, 03 Jan 2025 13:49:05 +0000
Message-ID: <370606.patch.2e61dd146bd7@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/2e61dd146bd79067d7260a4f511c99667b8f4f15
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e64344cb7e53990eeb94728c37fb126cd05423b5)
---
 pkgs/build-support/fetchgitiles/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgitiles/default.nix b/pkgs/build-support/fetchgitiles/default.nix
index 7dc26dfdf2f9..409f2f4e2bd6 100644
--- a/pkgs/build-support/fetchgitiles/default.nix
+++ b/pkgs/build-support/fetchgitiles/default.nix
@@ -3,24 +3,36 @@
 lib.makeOverridable (
   {
     url,
-    rev,
+    rev ? null,
+    tag ? null,
     name ? "source",
     ...
   }@args:
 
+  assert (
+    lib.assertMsg (lib.xor (tag == null) (
+      rev == null
+    )) "fetchFromGitiles requires one of either `rev` or `tag` to be provided (not both)."
+  );
+
+  let
+    realrev = (if tag != null then "refs/tags/" + tag else rev);
+  in
+
   fetchzip (
     {
       inherit name;
-      url = "${url}/+archive/${rev}.tar.gz";
+      url = "${url}/+archive/${realrev}.tar.gz";
       stripRoot = false;
       meta.homepage = url;
     }
     // removeAttrs args [
       "url"
+      "tag"
       "rev"
     ]
   )
   // {
-    inherit rev;
+    inherit rev tag;
   }
 )
