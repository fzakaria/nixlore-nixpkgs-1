From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] yarn-berry[_3|_4]: move to pkgs/by-name
Date: Sun, 10 Nov 2024 19:53:15 +0000
Message-ID: <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053/commits/e9079eafd76a472f3c23865a48964a75312a5fcc
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/ya/yarn-berry/package.nix        | 77 +++++++++++++++++++
 pkgs/by-name/ya/yarn-berry/update.sh          | 23 ++++++
 pkgs/by-name/ya/yarn-berry_3/package.nix      |  7 ++
 pkgs/by-name/ya/yarn-berry_4/package.nix      |  7 ++
 pkgs/development/tools/yarn-berry/default.nix | 77 -------------------
 pkgs/development/tools/yarn-berry/update.sh   | 23 ------
 pkgs/top-level/all-packages.nix               | 12 ---
 7 files changed, 114 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/ya/yarn-berry/package.nix
 create mode 100755 pkgs/by-name/ya/yarn-berry/update.sh
 create mode 100644 pkgs/by-name/ya/yarn-berry_3/package.nix
 create mode 100644 pkgs/by-name/ya/yarn-berry_4/package.nix
 delete mode 100644 pkgs/development/tools/yarn-berry/default.nix
 delete mode 100755 pkgs/development/tools/yarn-berry/update.sh

diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
new file mode 100644
index 000000000000..0c2cce109c35
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -0,0 +1,77 @@
+{
+  fetchFromGitHub,
+  lib,
+  nodejs,
+  stdenv,
+  testers,
+  yarn,
+  berryVersion ? 4,
+}:
+
+let
+  # Please be _very_ careful, when updating these versions,
+  # as they are used to generate FOD using fetchYarnDeps.
+  # At the very least run the tests prefetch-yarn-deps.tests
+  # and make sure the hashes do not change (and if they do, we'll
+  # need to add another version here for stability across nixpkgs)
+  version_4 = "4.5.3";
+  version_3 = "3.8.6";
+  hash_4 = "sha256-ywg+SYjFlWUMQftw1eZE5UY3nfxn6xy1NIawgmH/4vY=";
+  hash_3 = "sha256-DVmIY0cNmLiPi8B6VrHrXseDw9F6ApHxVn/KZxnWfpA=";
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yarn-berry";
+  version = if berryVersion == 4 then version_4 else version_3;
+
+  src = fetchFromGitHub {
+    owner = "yarnpkg";
+    repo = "berry";
+    rev = "@yarnpkg/cli/${finalAttrs.version}";
+    hash = if berryVersion == 4 then hash_4 else hash_3;
+  };
+
+  buildInputs = [
+    nodejs
+  ];
+
+  nativeBuildInputs = [
+    yarn
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    yarn workspace @yarnpkg/cli build:cli
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 ./packages/yarnpkg-cli/bundles/yarn.js "$out/bin/yarn"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://yarnpkg.com/";
+    description = "Fast, reliable, and secure dependency management";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [
+      ryota-ka
+      pyrox0
+      DimitarNestorov
+      gador
+    ];
+    platforms = platforms.unix;
+    mainProgram = "yarn";
+  };
+})
diff --git a/pkgs/by-name/ya/yarn-berry/update.sh b/pkgs/by-name/ya/yarn-berry/update.sh
new file mode 100755
index 000000000000..60c73bc0d3f3
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq
+
+set -eou pipefail
+
+payload=$(jq -cn --rawfile query /dev/stdin '{"query": $query}' <<EOF | curl -s -H "Authorization: bearer $GITHUB_TOKEN" -d '@-' https://api.github.com/graphql
+{
+  repository(owner: "yarnpkg", name: "berry") {
+    tag: refs(refPrefix: "refs/tags/@yarnpkg/cli/", first: 50, orderBy: {field: TAG_COMMIT_DATE, direction: DESC}) {
+      nodes {
+        name
+      }
+    }
+  }
+}
+EOF
+)
+
+version=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | max_by(split(\".\") | map(tonumber))" <<< "$payload")
+version3=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | map(select(. < \"4.0.0\")) | sort | last" <<< "$payload")
+
+update-source-version yarn-berry_4 "$version" --version-key="version_4"
+update-source-version yarn-berry_3 "$version3" --version-key="version_3"
diff --git a/pkgs/by-name/ya/yarn-berry_3/package.nix b/pkgs/by-name/ya/yarn-berry_3/package.nix
new file mode 100644
index 000000000000..ae8d931bf872
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry_3/package.nix
@@ -0,0 +1,7 @@
+{
+  yarn-berry,
+}:
+
+yarn-berry.override {
+  berryVersion = 3;
+}
diff --git a/pkgs/by-name/ya/yarn-berry_4/package.nix b/pkgs/by-name/ya/yarn-berry_4/package.nix
new file mode 100644
index 000000000000..1030d18b1dd6
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry_4/package.nix
@@ -0,0 +1,7 @@
+{
+  yarn-berry,
+}:
+
+yarn-berry.override {
+  berryVersion = 4;
+}
diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
deleted file mode 100644
index 0c2cce109c35..000000000000
--- a/pkgs/development/tools/yarn-berry/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  nodejs,
-  stdenv,
-  testers,
-  yarn,
-  berryVersion ? 4,
-}:
-
-let
-  # Please be _very_ careful, when updating these versions,
-  # as they are used to generate FOD using fetchYarnDeps.
-  # At the very least run the tests prefetch-yarn-deps.tests
-  # and make sure the hashes do not change (and if they do, we'll
-  # need to add another version here for stability across nixpkgs)
-  version_4 = "4.5.3";
-  version_3 = "3.8.6";
-  hash_4 = "sha256-ywg+SYjFlWUMQftw1eZE5UY3nfxn6xy1NIawgmH/4vY=";
-  hash_3 = "sha256-DVmIY0cNmLiPi8B6VrHrXseDw9F6ApHxVn/KZxnWfpA=";
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yarn-berry";
-  version = if berryVersion == 4 then version_4 else version_3;
-
-  src = fetchFromGitHub {
-    owner = "yarnpkg";
-    repo = "berry";
-    rev = "@yarnpkg/cli/${finalAttrs.version}";
-    hash = if berryVersion == 4 then hash_4 else hash_3;
-  };
-
-  buildInputs = [
-    nodejs
-  ];
-
-  nativeBuildInputs = [
-    yarn
-  ];
-
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-    yarn workspace @yarnpkg/cli build:cli
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm 755 ./packages/yarnpkg-cli/bundles/yarn.js "$out/bin/yarn"
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://yarnpkg.com/";
-    description = "Fast, reliable, and secure dependency management";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [
-      ryota-ka
-      pyrox0
-      DimitarNestorov
-      gador
-    ];
-    platforms = platforms.unix;
-    mainProgram = "yarn";
-  };
-})
diff --git a/pkgs/development/tools/yarn-berry/update.sh b/pkgs/development/tools/yarn-berry/update.sh
deleted file mode 100755
index 60c73bc0d3f3..000000000000
--- a/pkgs/development/tools/yarn-berry/update.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl jq
-
-set -eou pipefail
-
-payload=$(jq -cn --rawfile query /dev/stdin '{"query": $query}' <<EOF | curl -s -H "Authorization: bearer $GITHUB_TOKEN" -d '@-' https://api.github.com/graphql
-{
-  repository(owner: "yarnpkg", name: "berry") {
-    tag: refs(refPrefix: "refs/tags/@yarnpkg/cli/", first: 50, orderBy: {field: TAG_COMMIT_DATE, direction: DESC}) {
-      nodes {
-        name
-      }
-    }
-  }
-}
-EOF
-)
-
-version=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | max_by(split(\".\") | map(tonumber))" <<< "$payload")
-version3=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | map(select(. < \"4.0.0\")) | sort | last" <<< "$payload")
-
-update-source-version yarn-berry_4 "$version" --version-key="version_4"
-update-source-version yarn-berry_3 "$version3" --version-key="version_3"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 149a3365bbef..2cb886b44926 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5730,18 +5730,6 @@ with pkgs;
 
   yapf = with python3Packages; toPythonApplication yapf;
 
-  inherit
-    ({
-      yarn-berry_3 = callPackage ../development/tools/yarn-berry { berryVersion = 3; };
-
-      yarn-berry_4 = callPackage ../development/tools/yarn-berry { };
-    })
-    yarn-berry_3
-    yarn-berry_4
-    ;
-
-  yarn-berry = yarn-berry_4;
-
   yarn2nix-moretea = callPackage ../development/tools/yarn2nix-moretea/yarn2nix { pkgs = pkgs.__splicedPackages; };
 
   inherit (yarn2nix-moretea)
