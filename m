From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bear: 3.1.5 -> 3.1.6
Date: Mon, 24 Mar 2025 16:37:35 +0000
Message-ID: <392770.patch.e6c5f1f5f4cf@nixpkgs.nixlore.dev>
In-Reply-To: <392770@nixpkgs.nixlore.dev>
References: <392770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392770/commits/e6c5f1f5f4cf405ecfc95ada31e8fc9c929687b9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bear/0001-exclude-tests-from-all.patch | 10 ++++------
 pkgs/by-name/be/bear/package.nix                       |  4 ++--
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/be/bear/0001-exclude-tests-from-all.patch b/pkgs/by-name/be/bear/0001-exclude-tests-from-all.patch
index 041ab7246eed..4a72bb41bbed 100644
--- a/pkgs/by-name/be/bear/0001-exclude-tests-from-all.patch
+++ b/pkgs/by-name/be/bear/0001-exclude-tests-from-all.patch
@@ -1,11 +1,9 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f1ecfe0..9056f9d 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -83,8 +83,9 @@ ExternalProject_Add(BearSource
-             -DCMAKE_MODULE_LINKER_FLAGS:STRING=${CMAKE_MODULE_LINKER_FLAGS}
-             -DROOT_INSTALL_PREFIX:PATH=${CMAKE_INSTALL_PREFIX}
+@@ -85,8 +85,9 @@
              ${CMAKE_CACHE_ARGS_EXTRA}
+         BUILD_ALWAYS
+             1
 -        TEST_BEFORE_INSTALL
 +        TEST_EXCLUDE_FROM_MAIN
              1
@@ -13,7 +11,7 @@ index f1ecfe0..9056f9d 100644
          TEST_COMMAND
              ctest # or `ctest -T memcheck`
          )
-@@ -100,7 +101,8 @@ if (ENABLE_FUNC_TESTS)
+@@ -102,7 +103,8 @@
                  -DCMAKE_INSTALL_LIBDIR:PATH=${CMAKE_INSTALL_LIBDIR}
                  -DCMAKE_INSTALL_BINDIR:PATH=${CMAKE_INSTALL_BINDIR}
                  -DSTAGED_INSTALL_PREFIX:PATH=${STAGED_INSTALL_PREFIX}
diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
index d12fa91e31fe..5ace2224e728 100644
--- a/pkgs/by-name/be/bear/package.nix
+++ b/pkgs/by-name/be/bear/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bear";
-  version = "3.1.5";
+  version = "3.1.6";
 
   src = fetchFromGitHub {
     owner = "rizsotto";
     repo = "bear";
     rev = finalAttrs.version;
-    hash = "sha256-pwdjytP+kmTwozRl1Gd0jUqRs3wfvcYPqiQvVwa6s9c=";
+    hash = "sha256-fWNMjqF5PCjGfFGReKIUiJ5lv8z6j7HeBn5hvbnV2V4=";
   };
 
   strictDeps = true;
