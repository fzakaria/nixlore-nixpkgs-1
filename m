From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pettingzoo: 1.24.3 -> 1.25.1
Date: Fri, 18 Apr 2025 20:51:01 +0000
Message-ID: <399853.patch.50bf17133821@nixpkgs.nixlore.dev>
In-Reply-To: <399853@nixpkgs.nixlore.dev>
References: <399853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399853/commits/50bf171338216666d9258a78e9c9d15801f3dd0a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/PettingZoo/compare/refs/tags/1.24.3...refs/tags/1.25.1

Changelog: https://github.com/Farama-Foundation/PettingZoo/releases/tag/1.25.1
---
 .../python-modules/pettingzoo/default.nix     | 41 ++++++++++---------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pettingzoo/default.nix b/pkgs/development/python-modules/pettingzoo/default.nix
index 347ec5eddf4e..f5f2926b9a89 100644
--- a/pkgs/development/python-modules/pettingzoo/default.nix
+++ b/pkgs/development/python-modules/pettingzoo/default.nix
@@ -1,47 +1,50 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  chess,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   gymnasium,
   numpy,
-  pillow,
-  pre-commit,
-  pybox2d,
+
+  # optional-dependencies
   pygame,
   pymunk,
+  chess,
+  rlcard,
+  shimmy,
+  pillow,
+  pybox2d,
+  scipy,
+  pre-commit,
   pynput,
   pytest,
   pytest-cov-stub,
   pytest-markdown-docs,
   pytest-xdist,
+
+  # tests
   pytestCheckHook,
-  pythonOlder,
-  rlcard,
-  scipy,
-  setuptools,
-  shimmy,
-  stdenv,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "pettingzoo";
-  version = "1.24.3";
+  version = "1.25.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "PettingZoo";
     tag = version;
-    hash = "sha256-TVM4MrA4W6AIWEdBIecI85ahJAAc21f27OzCxSpOoZU=";
+    hash = "sha256-e25+UNCGjBOAt2f440d6W4lvhxKXRmwLfDvNxeC2Jfk=";
   };
 
   build-system = [
     setuptools
-    wheel
   ];
 
   dependencies = [
@@ -113,11 +116,11 @@ buildPythonPackage rec {
       "test_multi_episode_parallel_env_wrapper"
     ];
 
-  meta = with lib; {
+  meta = {
     description = "API standard for multi-agent reinforcement learning environments, with popular reference environments and related utilities";
     homepage = "https://github.com/Farama-Foundation/PettingZoo";
     changelog = "https://github.com/Farama-Foundation/PettingZoo/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
