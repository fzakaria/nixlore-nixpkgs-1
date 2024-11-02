From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.svg-path: refactor
Date: Sat, 02 Nov 2024 17:18:49 +0000
Message-ID: <353174.patch.51a85e0829f0@nixpkgs.nixlore.dev>
In-Reply-To: <353174@nixpkgs.nixlore.dev>
References: <353174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353174/commits/51a85e0829f07633c65489db4af1195eb10489f6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/svg-path/default.nix          | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/svg-path/default.nix b/pkgs/development/python-modules/svg-path/default.nix
index 1d2ff7122d27..093970206927 100644
--- a/pkgs/development/python-modules/svg-path/default.nix
+++ b/pkgs/development/python-modules/svg-path/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   pillow,
   pytestCheckHook,
   pythonOlder,
@@ -10,15 +11,19 @@
 buildPythonPackage rec {
   pname = "svg.path";
   version = "6.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6Td0CjFqf+yGrNIXq2Im4RL1EygHhSQSa7fqnb57Gt4=";
+  src = fetchFromGitHub {
+    owner = "regebro";
+    repo = "svg.path";
+    rev = "refs/tags/${version}";
+    hash = "sha256-qes6cKw/Ok0WgcPO/NPuREVNUbnlhm82jF90dK7Ay8U=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pillow
     pytestCheckHook
@@ -34,6 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "SVG path objects and parser";
     homepage = "https://github.com/regebro/svg.path";
+    changelog = "https://github.com/regebro/svg.path/blob/${version}/CHANGES.txt";
     license = licenses.mit;
     maintainers = [ ];
   };
