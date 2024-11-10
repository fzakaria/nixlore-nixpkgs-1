From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] yarn-berry_3: init at 3.8.6
Date: Sun, 10 Nov 2024 19:53:10 +0000
Message-ID: <355053.patch.1b8744e27733@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053/commits/1b8744e27733058c2b5ab6414132ff419d7dbdeb
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/tools/yarn-berry/default.nix | 17 +++++++++++++++--
 pkgs/development/tools/yarn-berry/update.sh   |  4 +++-
 pkgs/top-level/all-packages.nix               | 13 ++++++++++++-
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
index 25cfdab64ad7..01cd0aa800fe 100644
--- a/pkgs/development/tools/yarn-berry/default.nix
+++ b/pkgs/development/tools/yarn-berry/default.nix
@@ -5,17 +5,30 @@
   stdenv,
   testers,
   yarn,
+  berryVersion ? 4,
 }:
 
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
 stdenv.mkDerivation (finalAttrs: {
   pname = "yarn-berry";
-  version = "4.5.3";
+  version = if berryVersion == 4 then version_4 else version_3;
 
   src = fetchFromGitHub {
     owner = "yarnpkg";
     repo = "berry";
     rev = "@yarnpkg/cli/${finalAttrs.version}";
-    hash = "sha256-ywg+SYjFlWUMQftw1eZE5UY3nfxn6xy1NIawgmH/4vY=";
+    hash = if berryVersion == 4 then hash_4 else hash_3;
   };
 
   buildInputs = [
diff --git a/pkgs/development/tools/yarn-berry/update.sh b/pkgs/development/tools/yarn-berry/update.sh
index 5ce8bc02c957..f2b09077c2cc 100755
--- a/pkgs/development/tools/yarn-berry/update.sh
+++ b/pkgs/development/tools/yarn-berry/update.sh
@@ -17,5 +17,7 @@ EOF
 )
 
 version=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | max_by(split(\".\") | map(tonumber))" <<< "$payload")
+version3=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | map(select(. < \"4.0.0\")) | sort | last" <<< "$payload")
 
-update-source-version yarn-berry "$version"
+update-source-version yarn-berry4 "$version" --version-key="version_4"
+update-source-version yarn-berry3 "$version3" --version-key="version_3"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42f40a1b32b0..de503fd5df57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -487,6 +487,7 @@ with pkgs;
     fixup-yarn-lock
     prefetch-yarn-deps
     yarnConfigHook
+    yarnBerry3ConfigHook
     yarnBuildHook
     yarnInstallHook
     fetchYarnDeps;
@@ -5728,7 +5729,17 @@ with pkgs;
 
   yapf = with python3Packages; toPythonApplication yapf;
 
-  yarn-berry = callPackage ../development/tools/yarn-berry { };
+  inherit
+    ({
+      yarn-berry_3 = callPackage ../development/tools/yarn-berry { berryVersion = 3; };
+
+      yarn-berry_4 = callPackage ../development/tools/yarn-berry { };
+    })
+    yarn-berry_3
+    yarn-berry_4
+    ;
+
+  yarn-berry = yarn-berry_4;
 
   yarn2nix-moretea = callPackage ../development/tools/yarn2nix-moretea/yarn2nix { pkgs = pkgs.__splicedPackages; };
 
