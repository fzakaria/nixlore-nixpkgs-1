From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromGitHub: use passthru instead of // to expose rev and friends
Date: Fri, 03 Jan 2025 00:25:10 +0000
Message-ID: <370432.patch.34a6819fd2d2@nixpkgs.nixlore.dev>
In-Reply-To: <370432@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432/commits/34a6819fd2d21ab3ae54e5e9108bf1c291dcb36b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 6d580b2e0656..bdf2c345256d 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -11,6 +11,7 @@ lib.makeOverridable (
 , sparseCheckout ? []
 , githubBase ? "github.com", varPrefix ? null
 , meta ? { }
+, passthru ? { }
 , ... # For hash agility
 }@args:
 
@@ -32,7 +33,7 @@ let
     # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
     position = "${position.file}:${toString position.line}";
   };
-  passthruAttrs = removeAttrs args [ "owner" "repo" "tag" "rev" "fetchSubmodules" "forceFetchGit" "private" "githubBase" "varPrefix" ];
+  extraFetcherAttrs = removeAttrs args [ "owner" "repo" "tag" "rev" "fetchSubmodules" "forceFetchGit" "private" "githubBase" "varPrefix" "meta" "passthru" ];
   varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
   useFetchGit = fetchSubmodules || (leaveDotGit == true) || deepClone || forceFetchGit || fetchLFS || (sparseCheckout != []);
   # We prefer fetchzip in cases we don't need submodules as the hash
@@ -63,17 +64,18 @@ let
 
   fetcherArgs = (if useFetchGit
     then {
-      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS; url = gitRepoUrl;
+      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS;
+      url = gitRepoUrl;
+      passthru = { inherit owner repo; } // passthru;
     } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
     else {
       url = "${baseUrl}/archive/${revWithTag}.tar.gz";
-
-      passthru = {
-        inherit gitRepoUrl;
-      };
+      passthru = { inherit owner repo tag rev gitRepoUrl; } // passthru;
     }
-  ) // privateAttrs // passthruAttrs // { inherit name; };
+  ) // {
+    inherit name;
+    meta = newMeta;
+  } // privateAttrs // extraFetcherAttrs;
 in
-
-fetcher fetcherArgs // { meta = newMeta; inherit owner repo tag; rev = revWithTag; }
+fetcher fetcherArgs
 )
