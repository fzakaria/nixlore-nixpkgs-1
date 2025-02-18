From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromGitHub: nixfmt
Date: Tue, 18 Feb 2025 17:01:27 +0000
Message-ID: <383154.patch.1ff925f85b34@nixpkgs.nixlore.dev>
In-Reply-To: <383154@nixpkgs.nixlore.dev>
References: <383154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383154/commits/1ff925f85b3417734bb90d6cc3b8744d35828441
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 246 +++++++++++++--------
 1 file changed, 156 insertions(+), 90 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 11f8bb6dbe74..ff4951b0506b 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -1,103 +1,169 @@
-{ lib, fetchgit, fetchzip }:
+{
+  lib,
+  fetchgit,
+  fetchzip,
+}:
 
 lib.makeOverridable (
-{ owner, repo
-, tag ? null
-, rev ? null
-, name ? "source"
-, fetchSubmodules ? false, leaveDotGit ? null
-, deepClone ? false, private ? false, forceFetchGit ? false
-, fetchLFS ? false
-, sparseCheckout ? []
-, githubBase ? "github.com", varPrefix ? null
-, meta ? { }
-, ... # For hash agility
-}@args:
+  {
+    owner,
+    repo,
+    tag ? null,
+    rev ? null,
+    name ? "source",
+    fetchSubmodules ? false,
+    leaveDotGit ? null,
+    deepClone ? false,
+    private ? false,
+    forceFetchGit ? false,
+    fetchLFS ? false,
+    sparseCheckout ? [ ],
+    githubBase ? "github.com",
+    varPrefix ? null,
+    meta ? { },
+    ... # For hash agility
+  }@args:
 
-assert (lib.assertMsg (lib.xor (tag == null) (rev == null)) "fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).");
+  assert (
+    lib.assertMsg (lib.xor (tag == null) (
+      rev == null
+    )) "fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both)."
+  );
 
-let
+  let
 
-  position = (if args.meta.description or null != null
-    then builtins.unsafeGetAttrPos "description" args.meta
-    else if tag != null then
-      builtins.unsafeGetAttrPos "tag" args
-    else
-      builtins.unsafeGetAttrPos "rev" args
-  );
-  baseUrl = "https://${githubBase}/${owner}/${repo}";
-  newMeta = meta // {
-    homepage = meta.homepage or baseUrl;
-  } // lib.optionalAttrs (position != null) {
-    # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
-    position = "${position.file}:${toString position.line}";
-  } // {
-    # GitHub exposes tag/release descriptions suitable for referencing
-    changelog = meta.changelog or (if tag != null then "${baseUrl}/releases/tag/${tag}/CHANGELOG.md" else []);
-  };
-  passthruAttrs = removeAttrs args [ "owner" "repo" "tag" "rev" "fetchSubmodules" "forceFetchGit" "private" "githubBase" "varPrefix" ];
-  varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
-  useFetchGit = fetchSubmodules || (leaveDotGit == true) || deepClone || forceFetchGit || fetchLFS || (sparseCheckout != []);
-  # We prefer fetchzip in cases we don't need submodules as the hash
-  # is more stable in that case.
-  fetcher =
-    if useFetchGit then fetchgit
-    # fetchzip may not be overridable when using external tools, for example nix-prefetch
-    else if fetchzip ? override then fetchzip.override { withUnzip = false; }
-    else fetchzip;
-  privateAttrs = lib.optionalAttrs private {
-    netrcPhase =
-      # When using private repos:
-      # - Fetching with git works using https://github.com but not with the GitHub API endpoint
-      # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
-      let machineName = if githubBase == "github.com" && !useFetchGit then "api.github.com" else githubBase;
-      in ''
-        if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
-          echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
-          exit 1
-        fi
-        cat > netrc <<EOF
-        machine ${machineName}
-                login ''$${varBase}USERNAME
-                password ''$${varBase}PASSWORD
-        EOF
-      '';
-    netrcImpureEnvVars = [ "${varBase}USERNAME" "${varBase}PASSWORD" ];
-  };
+    position = (
+      if args.meta.description or null != null then
+        builtins.unsafeGetAttrPos "description" args.meta
+      else if tag != null then
+        builtins.unsafeGetAttrPos "tag" args
+      else
+        builtins.unsafeGetAttrPos "rev" args
+    );
+    baseUrl = "https://${githubBase}/${owner}/${repo}";
+    newMeta =
+      meta
+      // {
+        homepage = meta.homepage or baseUrl;
+      }
+      // lib.optionalAttrs (position != null) {
+        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+        position = "${position.file}:${toString position.line}";
+      }
+      // {
+        # GitHub exposes tag/release descriptions suitable for referencing
+        changelog =
+          meta.changelog or (if tag != null then "${baseUrl}/releases/tag/${tag}/CHANGELOG.md" else [ ]);
+      };
+    passthruAttrs = removeAttrs args [
+      "owner"
+      "repo"
+      "tag"
+      "rev"
+      "fetchSubmodules"
+      "forceFetchGit"
+      "private"
+      "githubBase"
+      "varPrefix"
+    ];
+    varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
+    useFetchGit =
+      fetchSubmodules
+      || (leaveDotGit == true)
+      || deepClone
+      || forceFetchGit
+      || fetchLFS
+      || (sparseCheckout != [ ]);
+    # We prefer fetchzip in cases we don't need submodules as the hash
+    # is more stable in that case.
+    fetcher =
+      if useFetchGit then
+        fetchgit
+      # fetchzip may not be overridable when using external tools, for example nix-prefetch
+      else if fetchzip ? override then
+        fetchzip.override { withUnzip = false; }
+      else
+        fetchzip;
+    privateAttrs = lib.optionalAttrs private {
+      netrcPhase =
+        # When using private repos:
+        # - Fetching with git works using https://github.com but not with the GitHub API endpoint
+        # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
+        let
+          machineName = if githubBase == "github.com" && !useFetchGit then "api.github.com" else githubBase;
+        in
+        ''
+          if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
+            echo "Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
+            exit 1
+          fi
+          cat > netrc <<EOF
+          machine ${machineName}
+                  login ''$${varBase}USERNAME
+                  password ''$${varBase}PASSWORD
+          EOF
+        '';
+      netrcImpureEnvVars = [
+        "${varBase}USERNAME"
+        "${varBase}PASSWORD"
+      ];
+    };
 
-  gitRepoUrl = "${baseUrl}.git";
+    gitRepoUrl = "${baseUrl}.git";
 
-  revWithTag = if tag != null then "refs/tags/${tag}" else rev;
+    revWithTag = if tag != null then "refs/tags/${tag}" else rev;
 
-  fetcherArgs = (if useFetchGit
-    then {
-      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS; url = gitRepoUrl;
-    } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
-    else {
-      # Use the API endpoint for private repos, as the archive URI doesn't
-      # support access with GitHub's fine-grained access tokens.
-      #
-      # Use the archive URI for non-private repos, as the API endpoint has
-      # relatively restrictive rate limits for unauthenticated users.
-      url =
-        if private then
-          let
-            endpoint = "/repos/${owner}/${repo}/tarball/${revWithTag}";
-          in
-          if githubBase == "github.com" then
-            "https://api.github.com${endpoint}"
-          else
-            "https://${githubBase}/api/v3${endpoint}"
+    fetcherArgs =
+      (
+        if useFetchGit then
+          {
+            inherit
+              tag
+              rev
+              deepClone
+              fetchSubmodules
+              sparseCheckout
+              fetchLFS
+              ;
+            url = gitRepoUrl;
+          }
+          // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
         else
-          "${baseUrl}/archive/${revWithTag}.tar.gz";
-      extension = "tar.gz";
+          {
+            # Use the API endpoint for private repos, as the archive URI doesn't
+            # support access with GitHub's fine-grained access tokens.
+            #
+            # Use the archive URI for non-private repos, as the API endpoint has
+            # relatively restrictive rate limits for unauthenticated users.
+            url =
+              if private then
+                let
+                  endpoint = "/repos/${owner}/${repo}/tarball/${revWithTag}";
+                in
+                if githubBase == "github.com" then
+                  "https://api.github.com${endpoint}"
+                else
+                  "https://${githubBase}/api/v3${endpoint}"
+              else
+                "${baseUrl}/archive/${revWithTag}.tar.gz";
+            extension = "tar.gz";
 
-      passthru = {
-        inherit gitRepoUrl;
+            passthru = {
+              inherit gitRepoUrl;
+            };
+          }
+      )
+      // privateAttrs
+      // passthruAttrs
+      // {
+        inherit name;
       };
-    }
-  ) // privateAttrs // passthruAttrs // { inherit name; };
-in
+  in
 
-fetcher fetcherArgs // { meta = newMeta; inherit owner repo tag; rev = revWithTag; }
+  fetcher fetcherArgs
+  // {
+    meta = newMeta;
+    inherit owner repo tag;
+    rev = revWithTag;
+  }
 )
