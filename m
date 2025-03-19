From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] conan: 2.9.1 -> 2.15.1
Date: Wed, 19 Mar 2025 18:13:11 +0000
Message-ID: <391343.patch.8ea308bc6f3d@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/8ea308bc6f3d8deede3cb04b81b6d9c16c5872f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/conan-io/conan/compare/refs/tags/2.9.1...refs/tags/2.15.1

Changelog: https://github.com/conan-io/conan/releases/tag/2.15.1
---
 pkgs/by-name/co/conan/package.nix | 49 ++++++++++++++++++-------------
 1 file changed, 28 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/co/conan/package.nix b/pkgs/by-name/co/conan/package.nix
index 50edea536250..98c9fe156347 100644
--- a/pkgs/by-name/co/conan/package.nix
+++ b/pkgs/by-name/co/conan/package.nix
@@ -5,27 +5,27 @@
   git,
   pkg-config,
   xcbuild,
-  python3,
+  python3Packages,
   zlib,
+  cmake,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "conan";
-  version = "2.9.1";
-  format = "setuptools";
+  version = "2.15.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "conan-io";
     repo = "conan";
     tag = version;
-    hash = "sha256-1KKXOvoSAemzafWvBoYFtxqgSObHcXe3GVPgG25VNm0=";
+    hash = "sha256-yJe8DOpIsrAoM5d0txppnq/B6VlOtkTIRfVl35KtCKI=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-  ];
+  build-system = with python3Packages; [ setuptools ];
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  dependencies =
+    with python3Packages;
     [
       bottle
       colorama
@@ -49,28 +49,32 @@ python3.pkgs.buildPythonApplication rec {
       pyopenssl
     ];
 
+  pythonRelaxDeps = [
+    "urllib3"
+    "distro"
+  ];
+
   nativeCheckInputs =
     [
       git
       pkg-config
       zlib
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-      xcbuild.xcrun
-    ]
-    ++ (with python3.pkgs; [
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ xcbuild.xcrun ]
+    ++ (with python3Packages; [
       mock
       parameterized
       pytest-xdist
       pytestCheckHook
       webtest
+      cmake
     ]);
 
+  dontUseCmakeConfigure = true;
+
   __darwinAllowLocalNetworking = true;
 
-  pythonImportsCheck = [
-    "conan"
-  ];
+  pythonImportsCheck = [ "conan" ];
 
   disabledTests =
     [
@@ -78,6 +82,10 @@ python3.pkgs.buildPythonApplication rec {
       "TestFTP"
       # Unstable test
       "test_shared_windows_find_libraries"
+      # 'cmake' tool version 'Any' is not available
+      "test_build"
+      # 'cmake' tool version '3.27' is not available
+      "test_metabuild"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Rejects paths containing nix
@@ -107,18 +115,17 @@ python3.pkgs.buildPythonApplication rec {
     "test/functional/tools/system/package_manager_test.py"
     "test/functional/tools_versions_test.py"
     "test/functional/util/test_cmd_args_to_string.py"
-    "test/integration/command/user_test.py"
-    "test/integration/command_v2/list_test.py"
     "test/performance/test_large_graph.py"
     "test/unittests/tools/env/test_env_files.py"
+    "test/integration/ui/exit_with_code_test.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Decentralized and portable C/C++ package manager";
     mainProgram = "conan";
     homepage = "https://conan.io";
     changelog = "https://github.com/conan-io/conan/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ HaoZeke ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ HaoZeke ];
   };
 }
