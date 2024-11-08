From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python313Packages.yarl: 1.13.1 -> 1.17.1
Date: Fri, 08 Nov 2024 22:49:32 +0000
Message-ID: <354627.patch.9ba1a70f7f49@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/9ba1a70f7f49ed6651c0430387bc30e325de2039
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/yarl/blob/v1.17.1/CHANGES.rst
---
 pkgs/development/python-modules/yarl/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
index 356e3f792639..c44b11693176 100644
--- a/pkgs/development/python-modules/yarl/default.nix
+++ b/pkgs/development/python-modules/yarl/default.nix
@@ -8,6 +8,9 @@
   setuptools,
   idna,
   multidict,
+  propcache,
+  hypothesis,
+  pytest-codspeed,
   pytest-cov-stub,
   pytest-xdist,
   pytestCheckHook,
@@ -15,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "yarl";
-  version = "1.13.1";
+  version = "1.17.1";
 
   disabled = pythonOlder "3.8";
 
@@ -25,7 +28,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "yarl";
     rev = "refs/tags/v${version}";
-    hash = "sha256-I6/c5Q6/SRw8PIW4rPLKhVRVPRIC+n+Cz+UrKn5Pv/0=";
+    hash = "sha256-0/3hyx0n4UHlqZyGLGfdNlm04gCYiBjYYbaqRPoSfgA=";
   };
 
   build-system = [
@@ -37,6 +40,7 @@ buildPythonPackage rec {
   dependencies = [
     idna
     multidict
+    propcache
   ];
 
   preCheck = ''
@@ -45,6 +49,8 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
+    hypothesis
+    pytest-codspeed
     pytest-cov-stub
     pytest-xdist
     pytestCheckHook
