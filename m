From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yarl: 1.13.1 -> 1.18.0
Date: Tue, 26 Nov 2024 22:33:28 +0000
Message-ID: <359444.patch.1de2916342a0@nixpkgs.nixlore.dev>
In-Reply-To: <359444@nixpkgs.nixlore.dev>
References: <359444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359444/commits/1de2916342a0f4cb8b09eb4a81560b5c596a4de9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/yarl/compare/refs/tags/v1.13.1...v1.18.0

Changelog: https://github.com/aio-libs/yarl/blob/v1.18.0/CHANGES.rst
---
 pkgs/development/python-modules/yarl/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
index 356e3f792639..5948974654a5 100644
--- a/pkgs/development/python-modules/yarl/default.nix
+++ b/pkgs/development/python-modules/yarl/default.nix
@@ -6,8 +6,11 @@
   cython,
   expandvars,
   setuptools,
+  hypothesis,
   idna,
   multidict,
+  propcache,
+  pytest-codspeed,
   pytest-cov-stub,
   pytest-xdist,
   pytestCheckHook,
@@ -15,9 +18,9 @@
 
 buildPythonPackage rec {
   pname = "yarl";
-  version = "1.13.1";
+  version = "1.18.0";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   pyproject = true;
 
@@ -25,7 +28,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "yarl";
     rev = "refs/tags/v${version}";
-    hash = "sha256-I6/c5Q6/SRw8PIW4rPLKhVRVPRIC+n+Cz+UrKn5Pv/0=";
+    hash = "sha256-GJ8s2IQayaRL4FD8IooSIzjf6BJYrLdwlq/D8TGygmI=";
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
