From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yarnInstallHook: init
Date: Sun, 18 Aug 2024 06:15:43 +0000
Message-ID: <335523.patch.5d13dd8778db@nixpkgs.nixlore.dev>
In-Reply-To: <335523@nixpkgs.nixlore.dev>
References: <335523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335523/commits/5d13dd8778db6c6bb30daef3835562911dd2b46e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-yarn-deps/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 46 insertions(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index d0caa42dade1..ae3a8ea58acf 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -13,6 +13,9 @@
   cacert,
   callPackage,
   nix,
+  installShellFiles,
+  jq,
+  nodejs,
 }:
 
 let
@@ -175,4 +178,46 @@ in
       description = "Run yarn build in buildPhase";
     };
   } ./yarn-build-hook.sh;
+
+  yarnInstallHook = makeSetupHook {
+    name = "yarn-install-hook";
+    propagatedBuildInputs = [
+      installShellFiles
+      makeWrapper
+    ];
+    substitutions = {
+      hostNode = "${nodejs}/bin/node";
+      jq = "${jq}/bin/jq";
+      prunePart = ''
+        if [ -z "''${yarnKeepDevDeps-}" ]; then
+            # Yarn has a 'prune' command, but it's only a stub that instructs
+            # you to use `yarn install`. The goal of this prunePart is to
+            # remove the development dependencies from the resulted
+            # node_modules directory. Running yarn install here (again - after
+            # we ran it inyarnConfigHook), with the --production=true flag,
+            # should do the same thing.
+            if ! yarn install \
+                --frozen-lockfile \
+                --force \
+                --production=true \
+                --ignore-engines \
+                --ignore-platform \
+                --ignore-scripts \
+                --no-progress \
+                --non-interactive \
+                --offline
+            then
+              echo
+              echo
+              echo "ERROR: yarn install --production=true step failed"
+              echo
+              echo 'If yarn tried to download additional dependencies above, try setting `yarnKeepDevDeps = true`.'
+              echo
+
+              exit 1
+            fi
+        fi
+      '';
+    };
+  } ../build-npm-package/hooks/npm-install-hook.sh;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20f4696d8e66..fe47f26a0f58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -977,6 +977,7 @@ with pkgs;
     prefetch-yarn-deps
     yarnConfigHook
     yarnBuildHook
+    yarnInstallHook
     fetchYarnDeps;
 
   find-cursor = callPackage ../tools/X11/find-cursor { };
