From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rclip: 1.10.3 -> 1.11.0
Date: Thu, 28 Nov 2024 13:34:14 +0000
Message-ID: <359848.patch.9884d8921a59@nixpkgs.nixlore.dev>
In-Reply-To: <359848@nixpkgs.nixlore.dev>
References: <359848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359848/commits/9884d8921a594e5cc10b20b66fa6ec839dec9e08
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/yurijmikhalevich/rclip/compare/refs/tags/v1.10.3...v1.11.0

Changelog:
https://github.com/yurijmikhalevich/rclip/releases/tag/v1.11.0
---
 pkgs/by-name/rc/rclip/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index 8f422ebf659e..64275a277f22 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -5,38 +5,41 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "rclip";
-  version = "1.10.3";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yurijmikhalevich";
     repo = "rclip";
     rev = "refs/tags/v${version}";
-    hash = "sha256-MdqO6X1dbIzmDuDSjrbmKbQfPIPcyhVIbodERYu9PZU=";
+    hash = "sha256-bu9kz0CCq78lp+d2uPoApzZnVybwyWD/fwgnXYG52dk=";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     poetry-core
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
+    numpy
     open-clip-torch
     pillow
     requests
     torch
     torchvision
     tqdm
+    rawpy
   ];
 
-  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
-
   pythonRelaxDeps = [
+    "pillow"
     "torch"
     "torchvision"
   ];
 
   pythonImportsCheck = [ "rclip" ];
 
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
   disabledTestPaths = [
     # requires network
     "tests/e2e/test_rclip.py"
@@ -49,11 +52,12 @@ python3Packages.buildPythonApplication rec {
     "test_loads_full_model_when_text_processing_only_requested_and_checkpoint_doesnt_exist"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "AI-Powered Command-Line Photo Search Tool";
     homepage = "https://github.com/yurijmikhalevich/rclip";
-    license = licenses.mit;
-    maintainers = with maintainers; [ iynaix ];
+    changelog = "https://github.com/yurijmikhalevich/rclip/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iynaix ];
     mainProgram = "rclip";
   };
 }
