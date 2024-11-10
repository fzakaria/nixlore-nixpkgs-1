From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fetch-yarn-deps: add yarn-berry support
Date: Sun, 10 Nov 2024 19:53:12 +0000
Message-ID: <355053.patch.aef15357994b@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053/commits/aef15357994b0deed1a9b7a06b2aaf5f9c84a5af
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new argument has been added to fetch-yarn-deps:
`yarnVersion` which will default to `1` which uses
the original `yarn`.

For newer `yarn-berry` `yarn.lock`, one can set the
`yarnVersion` to either `3` or `4` which will use
yarn-berry3 or yarn-berry4 respectively.

The difference is the `yarn.lock` file, which follows
a different format, depending on the version.

This also adds the corresponding tests.

The added support for yarn.lock files > version 1 has been
inspired by @szlend from
https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2080460150

fixes #254369

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 .../node/fetch-yarn-deps/Readme.md            |  4 +
 .../node/fetch-yarn-deps/default.nix          | 89 +++++++++++++++++--
 .../tests/berry_3/package.json                |  7 ++
 .../fetch-yarn-deps/tests/berry_3/yarn.lock   | 30 +++++++
 .../tests/berry_4/package.json                |  7 ++
 .../fetch-yarn-deps/tests/berry_4/yarn.lock   | 30 +++++++
 .../node/fetch-yarn-deps/tests/default.nix    | 10 +++
 .../fetch-yarn-deps/yarn-berry-config-hook.sh | 31 +++++++
 .../yarn-berry-supported-archs.json           | 25 ++++++
 pkgs/development/tools/yarn-berry/update.sh   |  4 +-
 pkgs/top-level/all-packages.nix               |  1 +
 11 files changed, 230 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/Readme.md
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/package.json
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/yarn.lock
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/package.json
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/yarn.lock
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/yarn-berry-supported-archs.json

diff --git a/pkgs/build-support/node/fetch-yarn-deps/Readme.md b/pkgs/build-support/node/fetch-yarn-deps/Readme.md
new file mode 100644
index 000000000000..ed0f60159999
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/Readme.md
@@ -0,0 +1,4 @@
+Please be _very_ careful when changing the content of `yarn-berry-supported-archs.json`.
+This file is used to instruct `yarn-berry` which packages to fetch and install into our
+offline cache. If this file is changed, _ALL_ cached offline contents for `yarn-berry`
+are invalidated and will need their hashes to be updated!
diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 29a76d3d9f3e..45f1681b6e51 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -14,6 +14,8 @@
   prefetch-yarn-deps,
   fixup-yarn-lock,
   yarn,
+  yarn-berry_3,
+  yarn-berry_4,
   makeSetupHook,
   cacert,
   callPackage,
@@ -96,6 +98,9 @@ in
     };
   };
 
+  # TODO: Move from `yarnLock` environment variable to the actual `src` argument for
+  # `yarn` and `yarn-berry`. This should work for both versions in place, because both
+  # versions will look for a yarn.lock file in the current working directory (`src`)
   fetchYarnDeps =
     let
       f =
@@ -104,6 +109,7 @@ in
           src ? null,
           hash ? "",
           sha256 ? "",
+          yarnVersion ? 1,
           ...
         }@args:
         let
@@ -132,22 +138,71 @@ in
             dontInstall = true;
 
             nativeBuildInputs = [
-              prefetch-yarn-deps
+              (
+                {
+                  "1" = prefetch-yarn-deps;
+                  "3" = yarn-berry_3;
+                  "4" = yarn-berry_4;
+                }
+                .${builtins.toString yarnVersion}
+              )
               cacert
             ];
             GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
             NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
-            buildPhase = ''
-              runHook preBuild
+            configurePhase = lib.optionalString (yarnVersion > 1) ''
+              runHook preConfigure
 
+              export HOME="$NIX_BUILD_TOP"
+              export YARN_ENABLE_TELEMETRY=0
               yarnLock=''${yarnLock:=$PWD/yarn.lock}
-              mkdir -p $out
-              (cd $out; prefetch-yarn-deps --verbose --builder $yarnLock)
+              DIR=$(dirname $yarnLock)
+              if [ $DIR = "${builtins.storeDir}" ]; then
+                echo "Only a yarn.lock file has been passed (e.g. yarnLock = ./yarn.lock;)"
+                echo "Please change this so a directory can be deduced (e.g. yarnLock = finalAttrs.src + "/yarn.lock";)"
+                exit 1
+              fi
+              if [ ! -f $DIR/package.json ]; then
+                echo "No package.json has been found in the same directory as the yarn.lock file"
+                exit 1
+              fi
+              if ! grep -q "__metadata:" $DIR/yarn.lock; then
+                echo "This yarn.lock file appears to be a version 1 yarn.lock file"
+                echo "Please use fetchYarnDeps with yarnVersion = 1"
+                exit 1
+              fi
+              cp $DIR/yarn.lock $DIR/package.json $HOME/
+              chmod +w $HOME/yarn.lock $HOME/package.json
+              yarn config set enableGlobalCache false
+              yarn config set cacheFolder $out
+              yarn config set supportedArchitectures --json "$(cat ${./yarn-berry-supported-archs.json})"
 
-              runHook postBuild
+              runHook postConfigure
             '';
 
+            buildPhase =
+              ''
+                runHook preBuild
+
+                mkdir -p $out
+              ''
+              + lib.optionalString (yarnVersion > 1) ''
+                yarn install --immutable --mode skip-build
+              ''
+              + lib.optionalString (yarnVersion == 1) ''
+                yarnLock=''${yarnLock:=$PWD/yarn.lock}
+                if grep -q "__metadata:" $yarnLock; then
+                  echo "This yarn.lock file does not appear to be a version 1 yarn.lock file"
+                  echo "Please use fetchYarnDeps with eiher yarnVersion = 3 or yarnVersion = 4"
+                  exit 1
+                fi
+                (cd $out; prefetch-yarn-deps --verbose --builder $yarnLock)
+              ''
+              + ''
+                runHook postBuild
+              '';
+
             outputHashMode = "recursive";
           }
           // hash_
@@ -174,6 +229,28 @@ in
     };
   } ./yarn-config-hook.sh;
 
+  yarnBerry3ConfigHook = makeSetupHook {
+    name = "yarn-config-hook";
+    propagatedBuildInputs = [ yarn-berry_3 ];
+    substitutions = {
+      yarn = lib.getExe yarn-berry_3;
+    };
+    meta = {
+      description = "Install nodejs dependencies from an offline yarn berry cache (version 3)";
+    };
+  } ./yarn-berry-config-hook.sh;
+
+  yarnBerry4ConfigHook = makeSetupHook {
+    name = "yarn-config-hook";
+    propagatedBuildInputs = [ yarn-berry_4 ];
+    substitutions = {
+      yarn = lib.getExe yarn-berry_4;
+    };
+    meta = {
+      description = "Install nodejs dependencies from an offline yarn berry cache (version 4)";
+    };
+  } ./yarn-berry-config-hook.sh;
+
   yarnBuildHook = makeSetupHook {
     name = "yarn-build-hook";
     meta = {
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/package.json b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/package.json
new file mode 100644
index 000000000000..418b021a0049
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/package.json
@@ -0,0 +1,7 @@
+{
+  "name": "yarn-testing",
+  "packageManager": "yarn@4.5.0",
+  "dependencies": {
+    "lit-html": "^3.2.1"
+  }
+}
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/yarn.lock b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/yarn.lock
new file mode 100644
index 000000000000..136794fafb6a
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_3/yarn.lock
@@ -0,0 +1,30 @@
+# This file is generated by running "yarn install" inside your project.
+# Manual changes might be lost - proceed with caution!
+
+__metadata:
+  version: 6
+  cacheKey: 10c0
+
+"@types/trusted-types@npm:^2.0.2":
+  version: 2.0.7
+  resolution: "@types/trusted-types@npm:2.0.7"
+  checksum: 4c4855f10de7c6c135e0d32ce462419d8abbbc33713b31d294596c0cc34ae1fa6112a2f9da729c8f7a20707782b0d69da3b1f8df6645b0366d08825ca1522e0c
+  languageName: node
+  linkType: hard
+
+"lit-html@npm:^3.2.1":
+  version: 3.2.1
+  resolution: "lit-html@npm:3.2.1"
+  dependencies:
+    "@types/trusted-types": "npm:^2.0.2"
+  checksum: 31c02df2148bf9a73545570cbe57aae01c4de1d9b44060b6ff13641837d38e39e6b1abcf92e13882cc84f5fee37605ed79602b91ad479728549014462808118e
+  languageName: node
+  linkType: hard
+
+"yarn-testing@workspace:.":
+  version: 0.0.0-use.local
+  resolution: "yarn-testing@workspace:."
+  dependencies:
+    lit-html: ^3.2.1
+  languageName: unknown
+  linkType: soft
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/package.json b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/package.json
new file mode 100644
index 000000000000..418b021a0049
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/package.json
@@ -0,0 +1,7 @@
+{
+  "name": "yarn-testing",
+  "packageManager": "yarn@4.5.0",
+  "dependencies": {
+    "lit-html": "^3.2.1"
+  }
+}
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/yarn.lock b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/yarn.lock
new file mode 100644
index 000000000000..345fbe233cb8
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/berry_4/yarn.lock
@@ -0,0 +1,30 @@
+# This file is generated by running "yarn install" inside your project.
+# Manual changes might be lost - proceed with caution!
+
+__metadata:
+  version: 8
+  cacheKey: 10c0
+
+"@types/trusted-types@npm:^2.0.2":
+  version: 2.0.7
+  resolution: "@types/trusted-types@npm:2.0.7"
+  checksum: 10c0/4c4855f10de7c6c135e0d32ce462419d8abbbc33713b31d294596c0cc34ae1fa6112a2f9da729c8f7a20707782b0d69da3b1f8df6645b0366d08825ca1522e0c
+  languageName: node
+  linkType: hard
+
+"lit-html@npm:^3.2.1":
+  version: 3.2.1
+  resolution: "lit-html@npm:3.2.1"
+  dependencies:
+    "@types/trusted-types": "npm:^2.0.2"
+  checksum: 10c0/31c02df2148bf9a73545570cbe57aae01c4de1d9b44060b6ff13641837d38e39e6b1abcf92e13882cc84f5fee37605ed79602b91ad479728549014462808118e
+  languageName: node
+  linkType: hard
+
+"yarn-testing@workspace:.":
+  version: 0.0.0-use.local
+  resolution: "yarn-testing@workspace:."
+  dependencies:
+    lit-html: "npm:^3.2.1"
+  languageName: unknown
+  linkType: soft
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix b/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
index 2d563dac87dc..d3864be70ea0 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
@@ -25,4 +25,14 @@
     yarnLock = ./giturl.lock;
     sha256 = "sha256-VPnyqN6lePQZGXwR7VhbFnP7/0/LB621RZwT1F+KzVQ=";
   };
+  berry_3 = testers.invalidateFetcherByDrvHash fetchYarnDeps {
+    yarnLock = "${./berry_3}/yarn.lock";
+    yarnVersion = 3;
+    sha256 = "sha256-eiVOpRHuAS7zb6JpCzS3TIHbqQU+wCrMItzZGrE6Fbo=";
+  };
+  berry_4 = testers.invalidateFetcherByDrvHash fetchYarnDeps {
+    yarnLock = "${./berry_4}/yarn.lock";
+    yarnVersion = 4;
+    sha256 = "sha256-Eq37qKn5P7rkufJBhME0OG/3BsWlCsFYVnWHP5uVhAQ=";
+  };
 }
diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh
new file mode 100644
index 000000000000..855564384b0f
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-config-hook.sh
@@ -0,0 +1,31 @@
+yarnBerryConfigHook(){
+    echo "Executing yarnBerryConfigHook"
+
+    # Use a constant HOME directory, don't use $NIX_BUILD_TOP because of
+    # https://github.com/NixOS/nixpkgs/issues/189691
+    mkdir -p "$TMP/home"
+    export HOME="$TMP/home"
+    if [[ -n "$yarnOfflineCache" ]]; then
+        offlineCache="$yarnOfflineCache"
+    fi
+    if [[ -z "$offlineCache" ]]; then
+        echo yarnConfigHook: No yarnOfflineCache or offlineCache were defined\! >&2
+        exit 2
+    fi
+
+    export YARN_ENABLE_TELEMETRY=0
+    yarn config set enableGlobalCache false
+    yarn config set enableScripts false
+    yarn config set cacheFolder "$offlineCache"
+
+    yarn install --immutable --immutable-cache
+
+    # TODO: Check if this is really needed
+    patchShebangs node_modules
+
+    echo "finished yarnConfigHook"
+}
+
+if [[ -z "${dontYarnInstallDeps-}" ]]; then
+    postConfigureHooks+=(yarnBerryConfigHook)
+fi
diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-supported-archs.json b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-supported-archs.json
new file mode 100644
index 000000000000..3316a3982c9d
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-berry-supported-archs.json
@@ -0,0 +1,25 @@
+{
+  "os": [
+    "darwin",
+    "linux",
+    "win32"
+  ],
+  "cpu": [
+    "arm",
+    "arm64",
+    "ia32",
+    "x64",
+    "loong64",
+    "mips",
+    "mipsel",
+    "ppc",
+    "ppc64",
+    "riscv64",
+    "s390",
+    "s390x"
+  ],
+  "libc": [
+    "glibc",
+    "musl"
+  ]
+}
diff --git a/pkgs/development/tools/yarn-berry/update.sh b/pkgs/development/tools/yarn-berry/update.sh
index f2b09077c2cc..60c73bc0d3f3 100755
--- a/pkgs/development/tools/yarn-berry/update.sh
+++ b/pkgs/development/tools/yarn-berry/update.sh
@@ -19,5 +19,5 @@ EOF
 version=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | max_by(split(\".\") | map(tonumber))" <<< "$payload")
 version3=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | map(select(. < \"4.0.0\")) | sort | last" <<< "$payload")
 
-update-source-version yarn-berry4 "$version" --version-key="version_4"
-update-source-version yarn-berry3 "$version3" --version-key="version_3"
+update-source-version yarn-berry_4 "$version" --version-key="version_4"
+update-source-version yarn-berry_3 "$version3" --version-key="version_3"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de503fd5df57..149a3365bbef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -488,6 +488,7 @@ with pkgs;
     prefetch-yarn-deps
     yarnConfigHook
     yarnBerry3ConfigHook
+    yarnBerry4ConfigHook
     yarnBuildHook
     yarnInstallHook
     fetchYarnDeps;
