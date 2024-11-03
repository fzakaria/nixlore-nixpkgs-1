From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.fsspec: refactor
Date: Sun, 03 Nov 2024 03:23:08 +0000
Message-ID: <353271.patch.e132c131d966@nixpkgs.nixlore.dev>
In-Reply-To: <353271@nixpkgs.nixlore.dev>
References: <353271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353271/commits/e132c131d966ee3abed7d614a7fe2e63186a24b8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fsspec/default.nix         | 52 +++++++++++++------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
index 79db1b7f43bd..f50260858afd 100644
--- a/pkgs/development/python-modules/fsspec/default.nix
+++ b/pkgs/development/python-modules/fsspec/default.nix
@@ -4,6 +4,8 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
   numpy,
   paramiko,
   pytest-asyncio,
@@ -31,7 +33,7 @@
 buildPythonPackage rec {
   pname = "fsspec";
   version = "2024.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -42,18 +44,15 @@ buildPythonPackage rec {
     hash = "sha256-Vc0vBayPg6zZ4+pxJsHChSGg0kjA0Q16+Gk0bO0IEpI=";
   };
 
-  propagatedBuildInputs = [
-    aiohttp
-    paramiko
-    requests
-    smbprotocol
-    tqdm
+  build-system = [
+    hatchling
+    hatch-vcs
   ];
 
   optional-dependencies = {
-    entrypoints = [ ];
     abfs = [ adlfs ];
     adl = [ adlfs ];
+    arrow = [ pyarrow ];
     dask = [
       dask
       distributed
@@ -63,28 +62,49 @@ buildPythonPackage rec {
       requests
       dropbox
     ];
+    entrypoints = [ ];
+    full = [
+      adlfs
+      aiohttp
+      dask
+      distributed
+      dropbox
+      # dropboxdrivefs
+      fusepy
+      gcsfs
+      libarchive-c
+      ocifs
+      panel
+      paramiko
+      pyarrow
+      pygit2
+      requests
+      s3fs
+      smbprotocol
+      tqdm
+    ];
+    fuse = [ fusepy ];
     gcs = [ gcsfs ];
     git = [ pygit2 ];
     github = [ requests ];
     gs = [ gcsfs ];
+    gui = [ panel ];
     hdfs = [ pyarrow ];
-    arrow = [ pyarrow ];
     http = [
       aiohttp
       requests
     ];
-    sftp = [ paramiko ];
-    s3 = [ s3fs ];
+    libarchive = [ libarchive-c ];
     oci = [ ocifs ];
+    s3 = [ s3fs ];
+    sftp = [ paramiko ];
     smb = [ smbprotocol ];
     ssh = [ paramiko ];
-    fuse = [ fusepy ];
-    libarchive = [ libarchive-c ];
-    gui = [ panel ];
     tqdm = [ tqdm ];
   };
 
   nativeCheckInputs = [
+    aiohttp
     numpy
     pytest-asyncio
     pytest-mock
@@ -127,11 +147,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fsspec" ];
 
-  meta = with lib; {
+  meta = {
     description = "Specification that Python filesystems should adhere to";
     homepage = "https://github.com/fsspec/filesystem_spec";
     changelog = "https://github.com/fsspec/filesystem_spec/raw/${version}/docs/source/changelog.rst";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
