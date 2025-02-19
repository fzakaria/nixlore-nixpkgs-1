From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matomo: fix postFixup
Date: Wed, 19 Feb 2025 17:53:03 +0000
Message-ID: <383445.patch.f681e44d3c25@nixpkgs.nixlore.dev>
In-Reply-To: <383445@nixpkgs.nixlore.dev>
References: <383445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383445/commits/f681e44d3c25a3e905cf31f6190a36f72fcde744
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

matomo started to use sha265 hashes upstream, starting from version 5.

(cherry picked from commit abb123fed9aa2eeb808b0e879d7cb605c2939dea)
---
 pkgs/servers/web-apps/matomo/default.nix | 30 ++++++++++++++----------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index d0c644dc8e0b..4e3fc6efac1f 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -105,19 +105,23 @@ let
       #
       # The filesToFix list may contain files that are exclusive to only one of the versions we build
       # make sure to test for existence to avoid erroring on an incompatible version and failing
-      postFixup = ''
-        pushd $out/share > /dev/null
-        for f in $filesToFix; do
-          if [ -f "$f" ]; then
-            length="$(wc -c "$f" | cut -d' ' -f1)"
-            hash="$(md5sum "$f" | cut -d' ' -f1)"
-            sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
-          else
-            echo "INFO(files-to-fix): $f does not exist in this version"
-          fi
-        done
-        popd > /dev/null
-      '';
+      postFixup =
+        let
+          hashCmd = if lib.versions.major version == "4" then "md5sum" else "sha256sum";
+        in
+        ''
+          pushd $out/share > /dev/null
+          for f in $filesToFix; do
+            if [ -f "$f" ]; then
+              length="$(wc -c "$f" | cut -d' ' -f1)"
+              hash="$(${hashCmd} "$f" | cut -d' ' -f1)"
+              sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
+            else
+              echo "INFO(files-to-fix): $f does not exist in this version"
+            fi
+          done
+          popd > /dev/null
+        '';
 
       passthru = {
         tests = nixosTests.matomo."${pname}";
