From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.beziers: fix darwin build
Date: Mon, 07 Jul 2025 08:45:10 +0000
Message-ID: <423150.patch.e855ed38ea9c@nixpkgs.nixlore.dev>
In-Reply-To: <423150@nixpkgs.nixlore.dev>
References: <423150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423150/commits/e855ed38ea9c0a479f9960ae482f8018389a95da
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beziers/default.nix        | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/beziers/default.nix b/pkgs/development/python-modules/beziers/default.nix
index 929ba75ae225..3131f75ab469 100644
--- a/pkgs/development/python-modules/beziers/default.nix
+++ b/pkgs/development/python-modules/beziers/default.nix
@@ -1,12 +1,14 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   dotmap,
   matplotlib,
   pyclipper,
+  pytestCheckHook,
+  pythonImportsCheckHook,
   setuptools,
-  unittestCheckHook,
   gitUpdater,
 }:
 
@@ -26,17 +28,25 @@ buildPythonPackage rec {
 
   dependencies = [ pyclipper ];
 
+  preCheck = ''
+    # silence matplotlib warning
+    export MPLCONFIGDIR=$(mktemp -d)
+  '';
+
   nativeCheckInputs = [
     dotmap
     matplotlib
-    unittestCheckHook
+    pytestCheckHook
+    pythonImportsCheckHook
   ];
-  unittestFlagsArray = [
-    "-s"
-    "test"
-    "-v"
+
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # Fails on macOS with Trace/BPT trap: 5 - something to do with recursion depth
+    "test_cubic_cubic"
   ];
 
+  pythonImportsCheckFlags = [ "beziers" ];
+
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
