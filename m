From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] orca-slicer v2.2.0-unstable-2025-01-06 -> v2.2.0-unstable-2025-01-23
Date: Tue, 25 Mar 2025 03:30:36 +0000
Message-ID: <392957.patch.eae6c6cd8212@nixpkgs.nixlore.dev>
In-Reply-To: <392957@nixpkgs.nixlore.dev>
References: <392957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392957/commits/eae6c6cd8212e9c6589a5e11e8f002badfdd60f5
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13eb9ce5b5c051be0fa1d0ff073ea8db6dc14d54)
---
 pkgs/by-name/or/orca-slicer/package.nix       | 15 +++--
 .../or/orca-slicer/patches/fix-boost.patch    | 60 -------------------
 2 files changed, 7 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/or/orca-slicer/patches/fix-boost.patch

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 73ed55bb1a79..faa025a797f0 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -6,7 +6,7 @@
   cmake,
   pkg-config,
   wrapGAppsHook3,
-  boost,
+  boost186,
   cereal,
   cgal,
   curl,
@@ -56,13 +56,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "orca-slicer";
-  version = "v2.2.0-unstable-2025-01-06";
+  version = "v2.2.0-unstable-2025-01-23";
 
   src = fetchFromGitHub {
     owner = "SoftFever";
     repo = "OrcaSlicer";
-    rev = "99a0facfb3a5c9b4e661e536825c08393053cb53";
-    hash = "sha256-XWM04Vx65q+Vc+s3YLucS63IhGVw8ODhL2m+47nZKs8=";
+    rev = "1b1288c4353afca44edee323061bdd5c87fcafb9";
+    hash = "sha256-IPdKusP2cB5jgr6JjQVu8ZjJ2kiG6mfmfZtDVSlAFNg=";
   };
 
   nativeBuildInputs = [
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       binutils
-      (boost.override {
+      (boost186.override {
         enableShared = true;
         enableStatic = false;
         extraFeatures = [
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
           "filesystem"
         ];
       })
-      boost.dev
+      boost186.dev
       cereal
       cgal
       curl
@@ -127,7 +127,6 @@ stdenv.mkDerivation rec {
     # Fix for webkitgtk linking
     ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
     ./patches/dont-link-opencv-world-orca.patch
-    ./patches/fix-boost.patch
   ];
 
   doCheck = true;
@@ -163,7 +162,7 @@ stdenv.mkDerivation rec {
     (lib.optionalString withSystemd "-ludev")
     "-L${mesa.osmesa}/lib"
     "-L${mesa.drivers}/lib"
-    "-L${boost}/lib"
+    "-L${boost186}/lib"
     "-lboost_log"
     "-lboost_log_setup"
   ];
diff --git a/pkgs/by-name/or/orca-slicer/patches/fix-boost.patch b/pkgs/by-name/or/orca-slicer/patches/fix-boost.patch
deleted file mode 100644
index aaced2fe79e5..000000000000
--- a/pkgs/by-name/or/orca-slicer/patches/fix-boost.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-diff --git a/src/libslic3r/PrintBase.cpp b/src/libslic3r/PrintBase.cpp
-index 25b282c7b..81ee858c2 100644
---- a/src/libslic3r/PrintBase.cpp
-+++ b/src/libslic3r/PrintBase.cpp
-@@ -79,7 +79,7 @@ std::string PrintBase::output_filename(const std::string &format, const std::str
- 			cfg.opt_string("input_filename_base") + default_ext :
- 			this->placeholder_parser().process(format, 0, &cfg);
-         if (filename.extension().empty())
--            filename = boost::filesystem::change_extension(filename, default_ext);
-+            filename.replace_extension(default_ext);
-         return filename.string();
-     } catch (std::runtime_error &err) {
-         throw Slic3r::PlaceholderParserError(L("Failed processing of the filename_format template.") + "\n" + err.what());
-diff --git a/src/slic3r/GUI/AuxiliaryDataViewModel.cpp b/src/slic3r/GUI/AuxiliaryDataViewModel.cpp
-index 50368b854..cad5cf545 100644
---- a/src/slic3r/GUI/AuxiliaryDataViewModel.cpp
-+++ b/src/slic3r/GUI/AuxiliaryDataViewModel.cpp
-@@ -337,7 +337,7 @@ wxDataViewItemArray AuxiliaryModel::ImportFile(AuxiliaryModelNode* sel, wxArrayS
-         dir_path += "\\" + src_bfs_path.filename().generic_wstring();
- 
-         boost::system::error_code ec;
--        if (!fs::copy_file(src_bfs_path, fs::path(dir_path.ToStdWstring()), fs::copy_option::overwrite_if_exists, ec))
-+        if (!fs::copy_file(src_bfs_path, fs::path(dir_path.ToStdWstring()), fs::copy_options::overwrite_existing, ec))
-             continue;
- 
-         // Update model data
-diff --git a/src/slic3r/GUI/Plater.cpp b/src/slic3r/GUI/Plater.cpp
-index f3782be14..e12f0c321 100644
---- a/src/slic3r/GUI/Plater.cpp
-+++ b/src/slic3r/GUI/Plater.cpp
-@@ -10265,7 +10265,7 @@ bool Plater::preview_zip_archive(const boost::filesystem::path& archive_path)
-                             std::replace(name.begin(), name.end(), '\\', '/');
-                             // rename if file exists
-                             std::string filename = path.filename().string();
--                            std::string extension = boost::filesystem::extension(path);
-+                            std::string extension = path.extension().string();
-                             std::string just_filename = filename.substr(0, filename.size() - extension.size());
-                             std::string final_filename = just_filename;
- 
-diff --git a/src/slic3r/GUI/RemovableDriveManager.cpp b/src/slic3r/GUI/RemovableDriveManager.cpp
-index a26e13448..83ec4695c 100644
---- a/src/slic3r/GUI/RemovableDriveManager.cpp
-+++ b/src/slic3r/GUI/RemovableDriveManager.cpp
-@@ -22,7 +22,6 @@
- #include <pwd.h>
- #include <boost/filesystem.hpp>
- #include <boost/system/error_code.hpp>
--#include <boost/filesystem/convenience.hpp>
- #include <boost/process.hpp>
- #endif
- 
-@@ -202,7 +201,7 @@ namespace search_for_drives_internal
- 				stat(path.c_str(), &buf);
- 				uid_t uid = buf.st_uid;
- 				if (getuid() == uid)
--					out.emplace_back(DriveData{ boost::filesystem::basename(boost::filesystem::path(path)), path });
-+					out.emplace_back(DriveData{ boost::filesystem::path(path).stem().string(), path });
- 			}
- 		}
- 	}
