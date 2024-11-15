From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sapi-python-client: fix build
Date: Fri, 15 Nov 2024 22:43:26 +0000
Message-ID: <356297.patch.f715fd34d1bf@nixpkgs.nixlore.dev>
In-Reply-To: <356297@nixpkgs.nixlore.dev>
References: <356297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356297/commits/f715fd34d1bf672d7ced1af288163c1842111a34
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f73153d6218cac7deef8c4ab98426062dd699f97)
---
 .../python-modules/kbcstorage/default.nix     | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/kbcstorage/default.nix b/pkgs/development/python-modules/kbcstorage/default.nix
index eea875bc398c..c7adc7438123 100644
--- a/pkgs/development/python-modules/kbcstorage/default.nix
+++ b/pkgs/development/python-modules/kbcstorage/default.nix
@@ -12,6 +12,8 @@
   setuptools-git-versioning,
   setuptools-scm,
   urllib3,
+  google-auth,
+  google-cloud-storage,
 }:
 
 buildPythonPackage rec {
@@ -33,19 +35,26 @@ buildPythonPackage rec {
       --replace-fail "urllib3<2.0.0" "urllib3"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-git-versioning
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "google-cloud-storage"
+    "google-auth"
+  ];
+
+  dependencies = [
     azure-storage-blob
     boto3
     python-dotenv
     requests
     responses
     urllib3
+    google-auth
+    google-cloud-storage
   ];
 
   # Requires API token and an active Keboola bucket
@@ -59,11 +68,11 @@ buildPythonPackage rec {
     "kbcstorage.tables"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Keboola Connection Storage API client";
     homepage = "https://github.com/keboola/sapi-python-client";
     changelog = "https://github.com/keboola/sapi-python-client/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mrmebelman ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrmebelman ];
   };
 }
