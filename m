From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] synadm: 0.47 -> 0.48
Date: Wed, 14 May 2025 10:23:32 +0000
Message-ID: <406990.patch.19122fb5d34e@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/19122fb5d34ed001e8f1ce2d93e8896f3d14b6f9
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/synadm/synadm/releases/tag/v0.48
---
 pkgs/by-name/sy/synadm/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sy/synadm/package.nix b/pkgs/by-name/sy/synadm/package.nix
index da29e374d217..9abb85fb09bd 100644
--- a/pkgs/by-name/sy/synadm/package.nix
+++ b/pkgs/by-name/sy/synadm/package.nix
@@ -1,21 +1,26 @@
 {
   lib,
-  python3,
-  fetchPypi,
+  python3Packages,
+  fetchFromGitea,
   nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "synadm";
-  version = "0.47";
-  format = "setuptools";
+  version = "0.48";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Ts/WPonVa+DUvKKa/XbmDDWx3vW17z0orVaIREJfnO0=";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "synadm";
+    repo = "synadm";
+    tag = "v${version}";
+    hash = "sha256-6t4CXXt22/yR0gIxSsM/r+zJQeoKz5q/Ifg8PLNojLI=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
     click
     click-option-group
     dnspython
@@ -41,8 +46,9 @@ python3.pkgs.buildPythonApplication rec {
       conveniently issue commands available via its admin API's
       (element-hq/synapse@master/docs/admin_api)
     '';
-    changelog = "https://github.com/JOJ0/synadm/releases/tag/v${version}";
-    homepage = "https://github.com/JOJ0/synadm";
+    changelog = "https://codeberg.org/synadm/synadm/releases/tag/${src.tag}";
+    downloadPage = "https://codeberg.org/synadm/synadm";
+    homepage = "https://synadm.readthedocs.io/";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ hexa ];
   };
