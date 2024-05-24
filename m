From: "woynert" <woynertgamer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat: update conan 2.0.17 -> 2.3.1
Date: Fri, 24 May 2024 14:07:58 +0000
Message-ID: <314296.patch.ec7a02f6ca3c@nixpkgs.nixlore.dev>
In-Reply-To: <314296@nixpkgs.nixlore.dev>
References: <314296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314296/commits/ec7a02f6ca3c867a28465bd4024972a5692ca9e1
X-GitHub-Login: Woynert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/conan/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index a2f007a0fcf4..8958cb87c10d 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "conan";
-  version = "2.0.17";
+  version = "2.3.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "conan-io";
     repo = "conan";
     rev = "refs/tags/${version}";
-    hash = "sha256-liCeGe0WBW+tOjW81cqrFUiOEWYhlqsBVgns6SxjPNM=";
+    hash = "sha256-jFiOFJRe3t7I45I+JliNEAEdEdbr49n2ZcWtITRizAg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -103,6 +103,10 @@ python3.pkgs.buildPythonApplication rec {
     "conans/test/functional/util/test_cmd_args_to_string.py"
     "conans/test/integration/command_v2/list_test.py"
     "conans/test/unittests/tools/env/test_env_files.py"
+    "conans/test/functional/test_local_recipes_index.py" # requires cmake
+    "conans/test/functional/test_profile_detect_api.py" # requires /usr/bin/ldd
+    "conans/test/performance/test_large_graph.py" # can't find default profile
+    "conans/test/integration/command/runner_test.py" # requires docker
   ];
 
   meta = with lib; {
