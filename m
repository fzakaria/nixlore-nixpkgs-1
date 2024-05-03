From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dash: use new python naming scheme, clean up
Date: Fri, 03 May 2024 21:11:07 +0000
Message-ID: <308889.patch.1f0d2af20be3@nixpkgs.nixlore.dev>
In-Reply-To: <308889@nixpkgs.nixlore.dev>
References: <308889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308889/commits/1f0d2af20be338190e605805141c404b9bf27de2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dash/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index e16984f97be2..c82a211d0e2b 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -4,12 +4,12 @@
   pythonOlder,
   fetchFromGitHub,
 
-  setuptools,
   nodejs,
   yarn,
   fixup-yarn-lock,
   fetchYarnDeps,
 
+  setuptools,
   flask,
   werkzeug,
   plotly,
@@ -50,7 +50,6 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools
     nodejs
     yarn
     fixup-yarn-lock
@@ -68,18 +67,19 @@ buildPythonPackage rec {
 
     yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
     fixup-yarn-lock yarn.lock
-
-    substituteInPlace package.json --replace jlpm yarn
+    substituteInPlace package.json --replace-fail jlpm yarn
     yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts
     patchShebangs node_modules
 
     # Generates the jupyterlab extension files
-    yarn run build:pack
+    yarn --offline run build:pack
 
     popd
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     flask
     werkzeug
     plotly
@@ -93,7 +93,7 @@ buildPythonPackage rec {
     nest-asyncio
   ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     celery = [
       celery
       redis
