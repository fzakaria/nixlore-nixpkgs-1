From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dm-tree: cleanup
Date: Tue, 25 Mar 2025 22:06:17 +0000
Message-ID: <393216.patch.b375f56bd4fb@nixpkgs.nixlore.dev>
In-Reply-To: <393216@nixpkgs.nixlore.dev>
References: <393216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393216/commits/b375f56bd4fb77d105121d9a08b08adb7a9ed7f2
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dm-tree/0003-don-t-configure-apple.patch  | 21 -------------------
 .../python-modules/dm-tree/default.nix        |  5 ++++-
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 5 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dm-tree/0003-don-t-configure-apple.patch

diff --git a/pkgs/development/python-modules/dm-tree/0003-don-t-configure-apple.patch b/pkgs/development/python-modules/dm-tree/0003-don-t-configure-apple.patch
deleted file mode 100644
index ac51e3bd50d1..000000000000
--- a/pkgs/development/python-modules/dm-tree/0003-don-t-configure-apple.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/tree/CMakeLists.txt b/tree/CMakeLists.txt
-index 4fd1b1a..2d1d9d3 100644
---- a/tree/CMakeLists.txt
-+++ b/tree/CMakeLists.txt
-@@ -40,16 +40,6 @@ if (NOT (WIN32 OR MSVC))
-   endif()
- endif()
- 
--if(APPLE)
--  # On MacOS:
--  #   -undefined dynamic_lookup is necessary for pybind11 linking
--  set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wno-everything -w -undefined dynamic_lookup")
--
--  # On MacOS, we need this so that CMake will use the right Python if the user
--  # has a virtual environment active
--  set (CMAKE_FIND_FRAMEWORK LAST)
--endif()
--
- # Fetch pybind to be able to use pybind11_add_module symbol.
- set(PYBIND_VER v2.10.1)
- include(FetchContent)
diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
index 8192377125f5..3e9b803192fc 100644
--- a/pkgs/development/python-modules/dm-tree/default.nix
+++ b/pkgs/development/python-modules/dm-tree/default.nix
@@ -30,13 +30,16 @@ buildPythonPackage rec {
     tag = version;
     hash = "sha256-cHuaqA89r90TCPVHNP7B1cfK+WxqmfTXndJ/dRdmM24=";
   };
-
   # Allows to forward cmake args through the conventional `cmakeFlags`
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail \
         "cmake_args = [" \
         'cmake_args = [ *os.environ.get("cmakeFlags", "").split(),'
+    substituteInPlace tree/CMakeLists.txt \
+      --replace-fail \
+        "CMAKE_CXX_STANDARD 14" \
+        "CMAKE_CXX_STANDARD 17"
   '';
   cmakeFlags = [
     (lib.cmakeBool "USE_SYSTEM_ABSEIL" true)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7543f3ec1f8c..1cda76d0ea93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3945,7 +3945,7 @@ self: super: with self; {
   dm-sonnet = callPackage ../development/python-modules/dm-sonnet { };
 
   dm-tree = callPackage ../development/python-modules/dm-tree {
-    abseil-cpp = pkgs.abseil-cpp.override { cxxStandard = "14"; };
+    inherit (pkgs) abseil-cpp;
   };
 
   dmenu-python = callPackage ../development/python-modules/dmenu { };
