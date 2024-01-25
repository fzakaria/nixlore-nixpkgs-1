From: "DS" <commits@sidhion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: add deprecation warning for dead code.
Date: Thu, 25 Jan 2024 09:32:06 +0000
Message-ID: <283721.patch.6016336d3e9b@nixpkgs.nixlore.dev>
In-Reply-To: <283721@nixpkgs.nixlore.dev>
References: <283721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283721/commits/6016336d3e9b274febd39b735f56d53bbe217b83
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dockerTools.mergeDrvs` hasn't been used since it was first introduced
in commit 4a4561ce244c0cea1cb07fd02f176b11f094f570. No other public
usage of `mergeDrvs` was found on GitHub, so it is being deprecated.
---
 pkgs/build-support/docker/default.nix | 57 ++++++++++++++++-----------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 23e439c6c423..190795bb7fe2 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -146,31 +146,40 @@ rec {
 
   # buildEnv creates symlinks to dirs, which is hard to edit inside the overlay VM
   mergeDrvs =
-    { derivations
-    , onlyDeps ? false
-    }:
-    runCommand "merge-drvs"
-      {
-        inherit derivations onlyDeps;
-      } ''
-      if [[ -n "$onlyDeps" ]]; then
-        echo $derivations > $out
-        exit 0
-      fi
+    let
+      warnMsg = "dockerTools.mergeDrvs is deprecated and will be removed after 24.05 due to lack of tests, "
+        + "documentation, being in the wrong place (its behaviour is not related to dockerTools), and "
+        + "having a misleading name. If you depend on this function, please visit "
+        + "https://github.com/NixOS/nixpkgs/issues/283952";
+
+      mergeDrvsFunc =
+        { derivations
+        , onlyDeps ? false
+        }:
+        runCommand "merge-drvs"
+          {
+            inherit derivations onlyDeps;
+          } ''
+          if [[ -n "$onlyDeps" ]]; then
+            echo $derivations > $out
+            exit 0
+          fi
 
-      mkdir $out
-      for derivation in $derivations; do
-        echo "Merging $derivation..."
-        if [[ -d "$derivation" ]]; then
-          # If it's a directory, copy all of its contents into $out.
-          cp -drf --preserve=mode -f $derivation/* $out/
-        else
-          # Otherwise treat the derivation as a tarball and extract it
-          # into $out.
-          tar -C $out -xpf $drv || true
-        fi
-      done
-    '';
+          mkdir $out
+          for derivation in $derivations; do
+            echo "Merging $derivation..."
+            if [[ -d "$derivation" ]]; then
+              # If it's a directory, copy all of its contents into $out.
+              cp -drf --preserve=mode -f $derivation/* $out/
+            else
+              # Otherwise treat the derivation as a tarball and extract it
+              # into $out.
+              tar -C $out -xpf $drv || true
+            fi
+          done
+        '';
+    in
+    lib.warn warnMsg mergeDrvsFunc;
 
   # Helper for setting up the base files for managing users and
   # groups, only if such files don't exist already. It is suitable for
