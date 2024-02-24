From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgagroal: migrato to by-name
Date: Sat, 24 Feb 2024 02:34:09 +0000
Message-ID: <291041.patch.7a0c418c6630@nixpkgs.nixlore.dev>
In-Reply-To: <291041@nixpkgs.nixlore.dev>
References: <291041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291041/commits/7a0c418c66305cdb7735f483496bf18407141f5f
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pg/pgagroal/do-not-search-libatomic.patch | 15 ++++++++++
 pkgs/by-name/pg/pgagroal/package.nix          | 29 +++++++++++++++++++
 .../tools/database/pgagroal/default.nix       | 29 -------------------
 .../pgagroal/do-not-search-libatomic.patch    | 15 ----------
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch
 create mode 100644 pkgs/by-name/pg/pgagroal/package.nix
 delete mode 100644 pkgs/development/tools/database/pgagroal/default.nix
 delete mode 100644 pkgs/development/tools/database/pgagroal/do-not-search-libatomic.patch

diff --git a/pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch b/pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch
new file mode 100644
index 000000000000..7f65205332b8
--- /dev/null
+++ b/pkgs/by-name/pg/pgagroal/do-not-search-libatomic.patch
@@ -0,0 +1,15 @@
+--- i/CMakeLists.txt
++++ w/CMakeLists.txt
+@@ -78,12 +78,6 @@
+ endif()
+ 
+ if (${CMAKE_SYSTEM_NAME} STREQUAL "Linux")
+-  find_package(Libatomic)
+-  if (LIBATOMIC_FOUND)
+-    message(STATUS "libatomic found")
+-  else ()
+-    message(FATAL_ERROR "libatomic needed")
+-  endif()
+ 
+   find_package(Systemd)
+   if (SYSTEMD_FOUND)
diff --git a/pkgs/by-name/pg/pgagroal/package.nix b/pkgs/by-name/pg/pgagroal/package.nix
new file mode 100644
index 000000000000..8ba0803d96bc
--- /dev/null
+++ b/pkgs/by-name/pg/pgagroal/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, cjson, cmake, docutils, libev, openssl, systemd }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pgagroal";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "agroal";
+    repo = "pgagroal";
+    rev = finalAttrs.version;
+    hash = "sha256-bgJvGJ35RdFopW88o+H1DLpG70anP197y6xrpRRrxUA=";
+  };
+
+  patches = [ ./do-not-search-libatomic.patch ];
+
+  nativeBuildInputs = [ cmake docutils ];
+
+  buildInputs = [ cjson libev openssl ]
+    ++ lib.optionals stdenv.isLinux [ systemd ];
+
+  meta = with lib; {
+    description = "High-performance connection pool for PostgreSQL";
+    homepage = "https://agroal.github.io/pgagroal/";
+    changelog = "https://github.com/agroal/pgagroal/releases/tag/${finalAttrs.version}";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.marsam ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/tools/database/pgagroal/default.nix b/pkgs/development/tools/database/pgagroal/default.nix
deleted file mode 100644
index 8ba0803d96bc..000000000000
--- a/pkgs/development/tools/database/pgagroal/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cjson, cmake, docutils, libev, openssl, systemd }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pgagroal";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "agroal";
-    repo = "pgagroal";
-    rev = finalAttrs.version;
-    hash = "sha256-bgJvGJ35RdFopW88o+H1DLpG70anP197y6xrpRRrxUA=";
-  };
-
-  patches = [ ./do-not-search-libatomic.patch ];
-
-  nativeBuildInputs = [ cmake docutils ];
-
-  buildInputs = [ cjson libev openssl ]
-    ++ lib.optionals stdenv.isLinux [ systemd ];
-
-  meta = with lib; {
-    description = "High-performance connection pool for PostgreSQL";
-    homepage = "https://agroal.github.io/pgagroal/";
-    changelog = "https://github.com/agroal/pgagroal/releases/tag/${finalAttrs.version}";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.marsam ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/development/tools/database/pgagroal/do-not-search-libatomic.patch b/pkgs/development/tools/database/pgagroal/do-not-search-libatomic.patch
deleted file mode 100644
index 7f65205332b8..000000000000
--- a/pkgs/development/tools/database/pgagroal/do-not-search-libatomic.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- i/CMakeLists.txt
-+++ w/CMakeLists.txt
-@@ -78,12 +78,6 @@
- endif()
- 
- if (${CMAKE_SYSTEM_NAME} STREQUAL "Linux")
--  find_package(Libatomic)
--  if (LIBATOMIC_FOUND)
--    message(STATUS "libatomic found")
--  else ()
--    message(FATAL_ERROR "libatomic needed")
--  endif()
- 
-   find_package(Systemd)
-   if (SYSTEMD_FOUND)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d3287366015..86d5a57c8107 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11989,8 +11989,6 @@ with pkgs;
 
   pg_top = callPackage ../tools/misc/pg_top { };
 
-  pgagroal = callPackage ../development/tools/database/pgagroal { };
-
   pgcenter = callPackage ../tools/misc/pgcenter { };
 
   pgmetrics = callPackage ../tools/misc/pgmetrics { };
