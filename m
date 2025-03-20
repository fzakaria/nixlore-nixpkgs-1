From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] openalSoft: refactor derivation
Date: Thu, 20 Mar 2025 20:37:10 +0000
Message-ID: <391655.patch.4ad877410096@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/4ad8774100963d344802085a7879c0dba188030d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openal-soft/default.nix         | 19 ++++---------------
 .../libraries/openal-soft/search-out.patch    | 12 ------------
 2 files changed, 4 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/libraries/openal-soft/search-out.patch

diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
index c26a20d66b88..ab32e4c62e70 100644
--- a/pkgs/development/libraries/openal-soft/default.nix
+++ b/pkgs/development/libraries/openal-soft/default.nix
@@ -30,16 +30,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ECrIkxMACPsWehtJWwTmoYj6hGcsdxwVuTiQywG36Y8=";
   };
 
-  patches = [
-    # this will make it find its own data files (e.g. HRTF profiles)
-    # without any other configuration
-    ./search-out.patch
-  ];
-  postPatch = ''
-    substituteInPlace core/helpers.cpp \
-      --replace "@OUT@" $out
-  '';
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -64,16 +54,15 @@ stdenv.mkDerivation rec {
       # Automatically links dependencies without having to rely on dlopen, thus
       # removes the need for NIX_LDFLAGS.
       "-DALSOFT_DLOPEN=OFF"
+
+      # allow oal-soft to find its own data files (e.g. HRTF profiles)
+      "-DALSOFT_SEARCH_INSTALL_DATADIR=1"
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       # https://github.com/NixOS/nixpkgs/issues/183774
-      "-DOSS_INCLUDE_DIR=${stdenv.cc.libc}/include"
+      "-DALSOFT_BACKEND_OSS=OFF"
     ];
 
-  postInstall = lib.optional pipewireSupport ''
-    remove-references-to -t ${pipewire.dev} $(readlink -f $out/lib/*.so)
-  '';
-
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
diff --git a/pkgs/development/libraries/openal-soft/search-out.patch b/pkgs/development/libraries/openal-soft/search-out.patch
deleted file mode 100644
index cad93490c8c7..000000000000
--- a/pkgs/development/libraries/openal-soft/search-out.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/core/helpers.cpp b/core/helpers.cpp
-index cff864c5..8c9bf602 100644
---- a/core/helpers.cpp
-+++ b/core/helpers.cpp
-@@ -179,6 +179,7 @@ auto SearchDataFiles(const std::string_view ext, const std::string_view subdir)
-         DirectorySearch(fs::path{buffer.get()}/path, ext, &results);
-     }
- #endif
-+    DirectorySearch("@OUT@/share/", ext, &results);
- 
-     return results;
- }
