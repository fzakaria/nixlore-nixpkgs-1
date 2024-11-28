From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stable-baselines3: 2.3.2-unstable-2024-11-04 -> 2.4.0
Date: Thu, 28 Nov 2024 07:58:30 +0000
Message-ID: <359773.patch.e820bbfd879d@nixpkgs.nixlore.dev>
In-Reply-To: <359773@nixpkgs.nixlore.dev>
References: <359773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359773/commits/e820bbfd879d7ec0a2929c46a1af23aa5ab1cc14
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/DLR-RM/stable-baselines3/compare/8f0b488bc5a897f1ac2b95f493bcb6b7e92d311c...v2.4.0

Changelog:
https://github.com/DLR-RM/stable-baselines3/releases/tag/v2.4.0
---
 .../stable-baselines3/default.nix             | 46 +++++++------------
 1 file changed, 17 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index 60f36cd6c050..ceb8ff03ca87 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -1,65 +1,53 @@
 {
   lib,
-  ale-py,
   buildPythonPackage,
-  cloudpickle,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cloudpickle,
   gymnasium,
   matplotlib,
   numpy,
-  opencv4,
   pandas,
-  pillow,
-  psutil,
-  pygame,
+  torch,
+
+  # tests
+  ale-py,
   pytestCheckHook,
-  pythonOlder,
   rich,
-  setuptools,
-  tensorboard,
-  torch,
   tqdm,
 }:
 buildPythonPackage rec {
   pname = "stable-baselines3";
-  version = "2.3.2-unstable-2024-11-04";
+  version = "2.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "stable-baselines3";
-    # commit with updated dependencies since gymnasium is not compatible with the latest release:
-    # https://github.com/DLR-RM/stable-baselines3/pull/1837
-    rev = "8f0b488bc5a897f1ac2b95f493bcb6b7e92d311c";
-    hash = "sha256-zhmNZ86lowFJKes3i/TBBBsO8ZMuUUQsphQ98IsmHd4=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OFmjAkUS0wrns5CkWjqR7zTjKLVPI/NrpVIKJhLAwYM=";
   };
 
-  pythonRelaxDeps = true;
-
   build-system = [ setuptools ];
 
   dependencies = [
-    ale-py
     cloudpickle
     gymnasium
     matplotlib
     numpy
-    opencv4
     pandas
-    pillow
-    psutil
-    pygame
-    rich
-    tensorboard
     torch
-    tqdm
   ];
 
   nativeCheckInputs = [
+    ale-py
     pytestCheckHook
-    torch
+    rich
+    tqdm
   ];
 
   pythonImportsCheck = [ "stable_baselines3" ];
@@ -81,7 +69,7 @@ buildPythonPackage rec {
   meta = {
     description = "PyTorch version of Stable Baselines, reliable implementations of reinforcement learning algorithms";
     homepage = "https://github.com/DLR-RM/stable-baselines3";
-    # changelog = "https://github.com/DLR-RM/stable-baselines3/releases/tag/v${version}";
+    changelog = "https://github.com/DLR-RM/stable-baselines3/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
