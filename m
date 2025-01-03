From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] fetchgitlab: add tag argument
Date: Fri, 03 Jan 2025 13:49:04 +0000
Message-ID: <370606.patch.2896352b3d17@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/2896352b3d17e34476c46551da5fb570c14db8d4
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4616db6469a88b99875e7804b8a21448e6ba61ef)
---
 pkgs/build-support/fetchgitlab/default.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index 62a8c88d3fe6..aef76270d5ec 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -9,7 +9,8 @@ lib.makeOverridable (
   {
     owner,
     repo,
-    rev,
+    rev ? null,
+    tag ? null,
     protocol ? "https",
     domain ? "gitlab.com",
     name ? "source",
@@ -22,6 +23,12 @@ lib.makeOverridable (
     ... # For hash agility
   }@args:
 
+  assert (
+    lib.assertMsg (lib.xor (tag == null) (
+      rev == null
+    )) "fetchFromGitLab requires one of either `rev` or `tag` to be provided (not both)."
+  );
+
   let
     slug = lib.concatStringsSep "/" (
       (lib.optional (group != null) group)
@@ -31,7 +38,9 @@ lib.makeOverridable (
       ]
     );
     escapedSlug = lib.replaceStrings [ "." "/" ] [ "%2E" "%2F" ] slug;
-    escapedRev = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] rev;
+    escapedRev = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] (
+      if tag != null then "refs/tags/" + tag else rev
+    );
     passthruAttrs = removeAttrs args [
       "protocol"
       "domain"
@@ -39,6 +48,7 @@ lib.makeOverridable (
       "group"
       "repo"
       "rev"
+      "tag"
       "fetchSubmodules"
       "forceFetchGit"
       "leaveDotGit"
@@ -58,6 +68,7 @@ lib.makeOverridable (
             inherit
               rev
               deepClone
+              tag
               fetchSubmodules
               sparseCheckout
               leaveDotGit
@@ -82,6 +93,11 @@ lib.makeOverridable (
   fetcher fetcherArgs
   // {
     meta.homepage = "${protocol}://${domain}/${slug}/";
-    inherit rev owner repo;
+    inherit
+      tag
+      rev
+      owner
+      repo
+      ;
   }
 )
