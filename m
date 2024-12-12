From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains: rename source-package arg `buildVer` -> `buildNumber`
Date: Thu, 12 Dec 2024 08:01:07 +0000
Message-ID: <364504.patch.96c42191419e@nixpkgs.nixlore.dev>
In-Reply-To: <364504@nixpkgs.nixlore.dev>
References: <364504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364504/commits/96c42191419e0f8a3e98a5a514e8ae33d7559b62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11369cdb18a1b047e6721fb12bc2893eb8dfd78e)
---
 pkgs/applications/editors/jetbrains/readme.md |  2 +-
 .../editors/jetbrains/source/build.nix        | 23 +++++++++----------
 .../editors/jetbrains/source/default.nix      |  4 ++--
 3 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 14dedbb79f49..8908d0b29633 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -20,7 +20,7 @@ To test the build process of every IDE (as well as the process for adding plugin
  - Source builds need a bit more effort, as they **aren't automated at the moment**:
    - Find the build of the stable release you want to target (usually different for pycharm and idea, should have three components)
    - I find this at https://jetbrains.com/updates/updates.xml (search for `product name="`, then `fullNumber`)
-   - Update the `version` & `buildVer` fields in source/default.nix
+   - Update the `version` & `buildNumber` fields in source/default.nix
    - Empty the `ideaHash`, `androidHash`, `jpsHash` and `restarterHash` (only `ideaHash` and `restarterHash` changes on a regular basis) fields and try to build to get the new hashes
    - Run `nix build .#jetbrains.(idea/pycharm)-community-src.src.src`, then `./source/build_maven.py source/idea_maven_artefacts.json result/`
    - Update `source/brokenPlugins.json` (from https://plugins.jetbrains.com/files/brokenPlugins.json)
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index b03d450cad76..2b9d1d046fa0 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -20,7 +20,7 @@
 , xorg
 
 , version
-, buildVer
+, buildNumber
 , buildType
 , ideaHash
 , androidHash
@@ -36,14 +36,14 @@ let
   ideaSrc = fetchFromGitHub {
     owner = "jetbrains";
     repo = "intellij-community";
-    rev = "${buildType}/${buildVer}";
+    rev = "${buildType}/${buildNumber}";
     hash = ideaHash;
   };
 
   androidSrc = fetchFromGitHub {
     owner = "jetbrains";
     repo = "android";
-    rev = "${buildType}/${buildVer}";
+    rev = "${buildType}/${buildNumber}";
     hash = androidHash;
   };
 
@@ -76,7 +76,7 @@ let
 
   libdbm = stdenv.mkDerivation {
     pname = "libdbm";
-    version = buildVer;
+    version = buildNumber;
     nativeBuildInputs = [ cmake pkg-config ];
     buildInputs = [ glib xorg.libX11 libdbusmenu ];
     inherit src;
@@ -96,12 +96,12 @@ let
 
   fsnotifier = stdenv.mkDerivation {
     pname = "fsnotifier";
-    version = buildVer;
+    version = buildNumber;
     inherit src;
     sourceRoot = "${src.name}/native/fsNotifier/linux";
     buildPhase = ''
       runHook preBuild
-      $CC -O2 -Wall -Wextra -Wpedantic -D "VERSION=\"${buildVer}\"" -std=c11 main.c inotify.c util.c -o fsnotifier
+      $CC -O2 -Wall -Wextra -Wpedantic -D "VERSION=\"${buildNumber}\"" -std=c11 main.c inotify.c util.c -o fsnotifier
       runHook postBuild
     '';
     installPhase = ''
@@ -114,7 +114,7 @@ let
 
   restarter = rustPlatform.buildRustPackage {
     pname = "restarter";
-    version = buildVer;
+    version = buildNumber;
     inherit src;
     sourceRoot = "${src.name}/native/restarter";
     cargoHash = restarterHash;
@@ -137,7 +137,7 @@ let
 
   jps-bootstrap = stdenvNoCC.mkDerivation {
     pname = "jps-bootstrap";
-    version = buildVer;
+    version = buildNumber;
     inherit src;
     sourceRoot = "${src.name}/platform/jps-bootstrap";
     nativeBuildInputs = [ ant makeWrapper jbr ];
@@ -201,8 +201,7 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "${buildType}-community";
-  inherit version;
-  buildNumber = buildVer;
+  inherit version buildNumber;
   name = "${pname}-${version}.tar.gz";
   inherit src;
   nativeBuildInputs = [ p7zip jbr jps-bootstrap ];
@@ -232,7 +231,7 @@ stdenvNoCC.mkDerivation rec {
       -e 's|MAVEN_REPO_HERE|${mvnRepo}/.m2/repository/|' \
       -e 's|MAVEN_PATH_HERE|${maven}/maven|' \
       -i build/deps/src/org/jetbrains/intellij/build/impl/BundledMavenDownloader.kt
-    echo '${buildVer}.SNAPSHOT' > build.txt
+    echo '${buildNumber}.SNAPSHOT' > build.txt
   '';
 
   configurePhase = ''
@@ -241,7 +240,7 @@ stdenvNoCC.mkDerivation rec {
     ln -s "$repo"/.m2 /build/.m2
     export JPS_BOOTSTRAP_COMMUNITY_HOME=/build/source
     jps-bootstrap \
-      -Dbuild.number=${buildVer} \
+      -Dbuild.number=${buildNumber} \
       -Djps.kotlin.home=${kotlin} \
       -Dintellij.build.target.os=linux \
       -Dintellij.build.target.arch=x64 \
diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
index 502383dab8ce..7c7b7c81f7c8 100644
--- a/pkgs/applications/editors/jetbrains/source/default.nix
+++ b/pkgs/applications/editors/jetbrains/source/default.nix
@@ -4,7 +4,7 @@
 {
   idea-community = callPackage ./build.nix {
     version = "2024.1.3";
-    buildVer = "241.17890.1";
+    buildNumber = "241.17890.1";
     buildType = "idea";
     ideaHash = "sha256-jWFnewxRkriSmV6CgGX1r//uaErMINfx3Z+JpkE34jk=";
     androidHash = "sha256-hX2YdRYNRg0guskNiYfxdl9osgZojRen82IhgA6G0Eo=";
@@ -14,7 +14,7 @@
   };
   pycharm-community = callPackage ./build.nix {
     version = "2024.1.3";
-    buildVer = "241.17890.14";
+    buildNumber = "241.17890.14";
     buildType = "pycharm";
     ideaHash = "sha256-tTB91/RHEWP/ZILPNFAbolVBLvgjLXTdD/uF/pdJ22Y=";
     androidHash = "sha256-hX2YdRYNRg0guskNiYfxdl9osgZojRen82IhgA6G0Eo=";
