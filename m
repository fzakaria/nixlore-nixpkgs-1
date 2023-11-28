From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fetchFromGitLab: Move static lists into a higher scope
Date: Tue, 28 Nov 2023 23:59:50 +0000
Message-ID: <270759.patch.b7cac87fa44b@nixpkgs.nixlore.dev>
In-Reply-To: <270759@nixpkgs.nixlore.dev>
References: <270759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270759/commits/b7cac87fa44bc690c45f10e0cd4fe20c5dedc2fd
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitlab/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index 146845e06a71..c957dd4e3653 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -1,5 +1,13 @@
 { fetchgit, fetchzip, lib }:
 
+let
+  inherit (lib) replaceStrings optional concatStringsSep;
+  escapeSlug = replaceStrings [ "." "/" ] [ "%2E" "%2F" ];
+  escapeRev = replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ];
+  passthruAttrs' = [ "protocol" "domain" "owner" "group" "repo" "rev" "fetchSubmodules" "leaveDotGit" "deepClone" ];
+
+in
+
 lib.makeOverridable (
 # gitlab example
 { owner, repo, rev, protocol ? "https", domain ? "gitlab.com", name ? "source", group ? null
@@ -8,10 +16,10 @@ lib.makeOverridable (
 } @ args:
 
 let
-  slug = lib.concatStringsSep "/" ((lib.optional (group != null) group) ++ [ owner repo ]);
-  escapedSlug = lib.replaceStrings [ "." "/" ] [ "%2E" "%2F" ] slug;
-  escapedRev = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] rev;
-  passthruAttrs = removeAttrs args [ "protocol" "domain" "owner" "group" "repo" "rev" "fetchSubmodules" "leaveDotGit" "deepClone" ];
+  slug = concatStringsSep "/" ((optional (group != null) group) ++ [ owner repo ]);
+  escapedSlug = escapeSlug slug;
+  escapedRev = escapeRev rev;
+  passthruAttrs = removeAttrs args passthruAttrs';
 
   useFetchGit = deepClone || fetchSubmodules || leaveDotGit;
   fetcher = if useFetchGit then fetchgit else fetchzip;
