From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromGitHub: take passthru and enhance overriding
Date: Fri, 08 Mar 2024 18:10:30 +0000
Message-ID: <294329.patch.4aff9247be8c@nixpkgs.nixlore.dev>
In-Reply-To: <294329@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329/commits/4aff9247be8c1df37770ee00bb6a2e4aafb0a92a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take optional argument `passthru` for custom passthru attribute set.

Pass the `meta` attribute down to the base builder instead of
attaching to the derivation via attribute set updating (`//`).

Attach attributes `owner`, `repo`, `rev` and `tags` via `passthru`
instead of attribute set update.
---
 pkgs/build-support/fetchgithub/default.nix | 24 ++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 6d580b2e0656..cbb3b987c24f 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -10,6 +10,7 @@ lib.makeOverridable (
 , fetchLFS ? false
 , sparseCheckout ? []
 , githubBase ? "github.com", varPrefix ? null
+, passthru ? { }
 , meta ? { }
 , ... # For hash agility
 }@args:
@@ -26,6 +27,9 @@ let
       builtins.unsafeGetAttrPos "rev" args
   );
   baseUrl = "https://${githubBase}/${owner}/${repo}";
+  newPassthru = {
+    inherit owner repo;
+  } // passthru;
   newMeta = meta // {
     homepage = meta.homepage or baseUrl;
   } // lib.optionalAttrs (position != null) {
@@ -63,17 +67,25 @@ let
 
   fetcherArgs = (if useFetchGit
     then {
-      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS; url = gitRepoUrl;
+      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS;
+      url = gitRepoUrl;
+      passthru = newPassthru;
     } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
     else {
       url = "${baseUrl}/archive/${revWithTag}.tar.gz";
 
       passthru = {
-        inherit gitRepoUrl;
-      };
+        inherit
+          gitRepoUrl
+          tag
+          ;
+        rev = revWithTag;
+      } // newPassthru;
     }
-  ) // privateAttrs // passthruAttrs // { inherit name; };
+  ) // privateAttrs // passthruAttrs // {
+    inherit name;
+    meta = newMeta;
+  };
 in
 
-fetcher fetcherArgs // { meta = newMeta; inherit owner repo tag; rev = revWithTag; }
-)
+fetcher fetcherArgs)
