From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.napari-console: 0.0.7 -> 0.0.9
Date: Sun, 18 Feb 2024 11:26:33 +0000
Message-ID: <289733.patch.693a5c335c0a@nixpkgs.nixlore.dev>
In-Reply-To: <289733@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733/commits/693a5c335c0a7e846d1d500faeb3ab14976ca48a
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-console/default.nix         | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
index 9072ada93f42..dc97b0ff59e7 100644
--- a/pkgs/development/python-modules/napari-console/default.nix
+++ b/pkgs/development/python-modules/napari-console/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "napari-console";
-  version = "0.0.7";
-  format = "pyproject";
+  version = "0.0.9";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "napari";
-    repo = pname;
+    repo = "napari-console";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vHLCVMgrcs54pGb48wQpc0h7QBIfE6r7hCSoDNI3QvA=";
+    hash = "sha256-3gOfiPx06G5c4eaLQ5kP45hUr6yw91esznJFacpO66Q=";
   };
 
   nativeBuildInputs = [
@@ -36,9 +36,6 @@ buildPythonPackage rec {
     qtconsole
   ];
 
-  # Circular dependency: napari
-  doCheck = false;
-
   pythonImportsCheck = [
     "napari_console"
   ];
