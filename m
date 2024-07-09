From: "cfhammill" <christopher.hammill@unityhealth.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai-triton: fix build module
Date: Tue, 09 Jul 2024 13:30:37 +0000
Message-ID: <325843.patch.e5fce3ca480c@nixpkgs.nixlore.dev>
In-Reply-To: <325843@nixpkgs.nixlore.dev>
References: <325843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325843/commits/e5fce3ca480c039246405e807f581df3c8c137b7
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai-triton/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
index d1aaed52052d..4f58eb94d7ed 100644
--- a/pkgs/development/python-modules/openai-triton/default.nix
+++ b/pkgs/development/python-modules/openai-triton/default.nix
@@ -91,8 +91,7 @@ buildPythonPackage rec {
         --replace "include (\''${CMAKE_CURRENT_SOURCE_DIR}/googletest.cmake)" ""\
         --replace "include(GoogleTest)" "find_package(GTest REQUIRED)"
 
-      cat << \EOF > python/triton/common/build.py
-
+      cat << \EOF >> python/triton/common/build.py
       def libcuda_dirs():
           return [ "${addDriverRunpath.driverLink}/lib" ]
       EOF
