From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry: move to `pkgs/by-name`
Date: Thu, 02 Jan 2025 11:14:39 +0000
Message-ID: <370189.patch.22274d9c68c6@nixpkgs.nixlore.dev>
In-Reply-To: <370189@nixpkgs.nixlore.dev>
References: <370189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370189/commits/22274d9c68c66e798a97191f4fea322d223fccbb
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/package.nix        | 63 +++++++++++++++++++
 pkgs/by-name/ya/yarn-berry/update.sh          | 21 +++++++
 pkgs/development/tools/yarn-berry/default.nix | 63 -------------------
 pkgs/development/tools/yarn-berry/update.sh   | 21 -------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 84 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/ya/yarn-berry/package.nix
 create mode 100755 pkgs/by-name/ya/yarn-berry/update.sh
 delete mode 100644 pkgs/development/tools/yarn-berry/default.nix
 delete mode 100755 pkgs/development/tools/yarn-berry/update.sh

diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
new file mode 100644
index 000000000000..2454f163958d
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchFromGitHub,
+  lib,
+  nodejs,
+  stdenv,
+  testers,
+  yarn,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yarn-berry";
+  version = "4.6.0";
+
+  src = fetchFromGitHub {
+    owner = "yarnpkg";
+    repo = "berry";
+    rev = "@yarnpkg/cli/${finalAttrs.version}";
+    hash = "sha256-POo/VPKC4mPZD73WUJOn5b7fo3ya41ic64iRCscjQ3w=";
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
+    ];
+    platforms = platforms.unix;
+    mainProgram = "yarn";
+  };
+})
diff --git a/pkgs/by-name/ya/yarn-berry/update.sh b/pkgs/by-name/ya/yarn-berry/update.sh
new file mode 100755
index 000000000000..5ce8bc02c957
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/update.sh
@@ -0,0 +1,21 @@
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
+
+update-source-version yarn-berry "$version"
diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
deleted file mode 100644
index 2454f163958d..000000000000
--- a/pkgs/development/tools/yarn-berry/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  nodejs,
-  stdenv,
-  testers,
-  yarn,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yarn-berry";
-  version = "4.6.0";
-
-  src = fetchFromGitHub {
-    owner = "yarnpkg";
-    repo = "berry";
-    rev = "@yarnpkg/cli/${finalAttrs.version}";
-    hash = "sha256-POo/VPKC4mPZD73WUJOn5b7fo3ya41ic64iRCscjQ3w=";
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
-    ];
-    platforms = platforms.unix;
-    mainProgram = "yarn";
-  };
-})
diff --git a/pkgs/development/tools/yarn-berry/update.sh b/pkgs/development/tools/yarn-berry/update.sh
deleted file mode 100755
index 5ce8bc02c957..000000000000
--- a/pkgs/development/tools/yarn-berry/update.sh
+++ /dev/null
@@ -1,21 +0,0 @@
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
-
-update-source-version yarn-berry "$version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faf644bc957b..a357a180f826 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5665,8 +5665,6 @@ with pkgs;
 
   yapf = with python3Packages; toPythonApplication yapf;
 
-  yarn-berry = callPackage ../development/tools/yarn-berry { };
-
   yarn2nix-moretea = callPackage ../development/tools/yarn2nix-moretea { pkgs = pkgs.__splicedPackages; };
 
   inherit (yarn2nix-moretea)
