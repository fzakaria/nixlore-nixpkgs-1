From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] yarnBuildHook: init
Date: Fri, 07 Jun 2024 13:37:20 +0000
Message-ID: <318015.patch.296556a320a0@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015/commits/296556a320a02a4a6d4933a49911af4c4c5d6cab
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-yarn-deps/default.nix          |  7 ++++++
 .../node/fetch-yarn-deps/yarn-build-hook.sh   | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 0b6ecd9ea4f4..d0caa42dade1 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -168,4 +168,11 @@ in
       description = "Install nodejs dependencies from an offline yarn cache produced by fetchYarnDeps";
     };
   } ./yarn-config-hook.sh;
+
+  yarnBuildHook = makeSetupHook {
+    name = "yarn-build-hook";
+    meta = {
+      description = "Run yarn build in buildPhase";
+    };
+  } ./yarn-build-hook.sh;
 }
diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
new file mode 100644
index 000000000000..914cf4b6f852
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
@@ -0,0 +1,25 @@
+yarnBuildHook() {
+    runHook preBuild
+    echo "Executing yarnBuildHook"
+
+    if [ -z "${yarnBuildScript-}" ]; then
+        yarnBuildScript="build"
+    fi
+
+    if ! type node > /dev/null 2>&1 ; then
+        echo yarnConfigHook WARNING: a node interpreter was not added to the \
+            build, and is probably required to run \'yarn $yarnBuildHook\'. \
+            A common symptom of this is getting \'command not found\' errors \
+            for Nodejs related tools.
+    fi
+
+    yarn --offline "$yarnBuildScript" \
+        $yarnBuildFlags "${yarnBuildFlagsArray[@]}"
+
+    echo "finished yarnBuildHook"
+    runHook postBuild
+}
+
+if [[ -z "${dontYarnBuild-}" && -z "${buildPhase-}" ]]; then
+    buildPhase=yarnBuildHook
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c96a9b843688..74767301471e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -987,6 +987,7 @@ with pkgs;
     fixup-yarn-lock
     prefetch-yarn-deps
     yarnConfigHook
+    yarnBuildHook
     fetchYarnDeps;
 
   find-cursor = callPackage ../tools/X11/find-cursor { };
