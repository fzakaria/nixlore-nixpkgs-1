From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genericUpdater: Add support for commit protocol
Date: Tue, 26 Dec 2023 01:56:14 +0000
Message-ID: <276828.patch.496a22b40c99@nixpkgs.nixlore.dev>
In-Reply-To: <276828@nixpkgs.nixlore.dev>
References: <276828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276828/commits/496a22b40c994b22d1bd99ebc67d1521a2a4341e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow it to work with _experimental-update-script-combinators.sequence.
---
 pkgs/common-updater/generic-updater.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
index e75a6dd7ab05..25008d664b93 100644
--- a/pkgs/common-updater/generic-updater.nix
+++ b/pkgs/common-updater/generic-updater.nix
@@ -105,7 +105,10 @@ let
       fi
 
       # update the nix expression
-      ${common-updater-scripts}/bin/update-source-version "$attr_path" "$latest_tag"
+      ${common-updater-scripts}/bin/update-source-version --print-changes "$attr_path" "$latest_tag"
+    else
+      # No changes for commit protocol.
+      echo "[]"
     fi
 
     echo "" >> ${fileForGitCommands}
@@ -114,4 +117,8 @@ let
 in {
   name = "generic-update-script";
   command = [ updateScript name pname version attrPath versionLister ignoredVersions rev-prefix odd-unstable patchlevel-unstable ];
+  supportedFeatures = [
+    # Stdout must contain output according to the updateScript commit protocol when the update script finishes with a non-zero exit code.
+    "commit"
+  ];
 }
