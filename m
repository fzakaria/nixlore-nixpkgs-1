From: "Charlie B" <charlie@charliebatten.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] prusa-slicer: Move boost log link from patch to args
Date: Fri, 22 Nov 2024 17:59:27 +0000
Message-ID: <358215.patch.fc6f9d18db32@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215/commits/fc6f9d18db32db316997feb2ccaa61beda64559f
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/prusa-slicer/281-dependencies.patch           | 10 ----------
 pkgs/applications/misc/prusa-slicer/default.nix        |  1 +
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/281-dependencies.patch b/pkgs/applications/misc/prusa-slicer/281-dependencies.patch
index fd5776b998ee..7ba338deb16c 100644
--- a/pkgs/applications/misc/prusa-slicer/281-dependencies.patch
+++ b/pkgs/applications/misc/prusa-slicer/281-dependencies.patch
@@ -58,13 +58,3 @@ index 78369233d..1f9c40aaf 100644
  )
  
  if (MSVC)
-diff --git a/tests/sla_print/CMakeLists.txt b/tests/sla_print/CMakeLists.txt
-index b244e76ac..b23f6d4bc 100644
---- a/tests/sla_print/CMakeLists.txt
-+++ b/tests/sla_print/CMakeLists.txt
-@@ -18,3 +18,5 @@ endif()
- 
- # catch_discover_tests(${_TEST_NAME}_tests TEST_PREFIX "${_TEST_NAME}: ")
- add_test(${_TEST_NAME}_tests ${_TEST_NAME}_tests ${CATCH_EXTRA_ARGS})
-+
-+add_definitions(-DBOOST_LOG_DYN_LINK)
diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 8dc78251ba6e..514d720256ad 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -167,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSLIC3R_STATIC=0"
     "-DSLIC3R_FHS=1"
     "-DSLIC3R_GTK=3"
+    "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
   ];
 
   postInstall = ''
