From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcm2niix: 1.0.20230411 -> 1.0.20240202
Date: Thu, 04 Jul 2024 15:44:21 +0000
Message-ID: <324595.patch.258378cc8a75@nixpkgs.nixlore.dev>
In-Reply-To: <324595@nixpkgs.nixlore.dev>
References: <324595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324595/commits/258378cc8a750290edeb048b5be71da755ae18a1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - build using zlib (not the included miniz) instead of cloudflareZlib by default since this
   should be more secure (cloudflareZlib is a fork and also less likely
   to be updated in nixpkgs since it's not even its own separate file)
 - update cloudflareZlib commit and URL
 - give `dcm2niix` access to `pigz` binary for parallel compression
 - split patch to remove git from patch to use Nix-fetched cloudflareZlib
   since the former is always needed
 - add changelog
 - refactor to finalAttrs style
---
 .../science/biology/dcm2niix/default.nix      | 50 ++++++++++++-------
 .../dcm2niix/dont-fetch-external-libs.patch   | 10 ----
 .../biology/dcm2niix/dont-use-git.patch       | 11 ++++
 3 files changed, 44 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/applications/science/biology/dcm2niix/dont-use-git.patch

diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
index a7f30dbc075d..b37dcbcb1ef4 100644
--- a/pkgs/applications/science/biology/dcm2niix/default.nix
+++ b/pkgs/applications/science/biology/dcm2niix/default.nix
@@ -2,45 +2,54 @@
 , stdenv
 , fetchFromGitHub
 , substituteAll
+, makeBinaryWrapper
 , cmake
 , openjpeg
+, pigz
 , yaml-cpp
+, zlib
 , batchVersion ? false
 , withJpegLs ? true
 , withOpenJpeg ? true
-, withCloudflareZlib ? true
+, withPigz ? false
+, withCloudflareZlib ? false
 }:
 
 let
   cloudflareZlib = fetchFromGitHub {
-    owner = "ningfei";
+    owner = "cloudflare";
     repo = "zlib";
-    # HEAD revision of the gcc.amd64 branch on 2023-03-28. Reminder to update
+    # HEAD revision of the gcc.amd64 branch on 2024-07-04. Reminder to update
     # whenever bumping package version.
-    rev = "f49b13c3380cf9677ae9a93641ebc6f770899def";
-    sha256 = "sha256-8HNFUGx2uuEb8UrGUiqkN+uVDX83YIisT2uO1Z7GCxc=";
+    rev = "92530568d2c128b4432467b76a3b54d93d6350bd";
+    hash = "sha256-rkbh1I+ZL97F0vATVcuo/mk9ZGJxKMhP4dj9Mz3dtys=";
   };
 in
-stdenv.mkDerivation rec {
-  version = "1.0.20230411";
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.0.20240202";
   pname = "dcm2niix";
 
   src = fetchFromGitHub {
     owner = "rordenlab";
     repo = "dcm2niix";
-    rev = "v${version}";
-    sha256 = "sha256-kOVEoqrk4l6sH8iDVx1QmOYP5tCufxsWnCnn9BibZ08=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-vJUPv/6KNCsU8UjwfktHdTlsweG7+UGgAEZeESfBkD8=";
   };
 
-  patches = lib.optionals withCloudflareZlib [
+  patches = [
+    ./dont-use-git.patch
+  ] ++ lib.optionals withCloudflareZlib [
     (substituteAll {
       src = ./dont-fetch-external-libs.patch;
       inherit cloudflareZlib;
     })
   ];
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = lib.optionals batchVersion [ yaml-cpp ]
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+  ];
+  buildInputs = [ zlib ] ++ lib.optionals batchVersion [ yaml-cpp ]
     ++ lib.optionals withOpenJpeg [ openjpeg openjpeg.dev ];
 
   cmakeFlags = lib.optionals batchVersion [
@@ -53,17 +62,24 @@ stdenv.mkDerivation rec {
     "-DOpenJPEG_DIR=${openjpeg}/lib/${openjpeg.pname}-${lib.versions.majorMinor openjpeg.version}"
   ] ++ lib.optionals withCloudflareZlib [
     "-DZLIB_IMPLEMENTATION=Cloudflare"
+  ] ++ lib.optionals (!withCloudflareZlib) [
+    "-DZLIB_IMPLEMENTATION=System"
   ];
 
-  meta = with lib; {
+  postInstall = lib.optionalString withPigz ''
+    wrapProgram $out/bin/dcm2niix --set PATH "${lib.makeBinPath [ pigz ]}"
+  '';
+
+  meta = {
     description = "DICOM to NIfTI converter";
     mainProgram = "dcm2niix";
     longDescription = ''
       dcm2niix is designed to convert neuroimaging data from the DICOM format to the NIfTI format.
     '';
     homepage = "https://www.nitrc.org/projects/dcm2nii";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ashgillman rbreslow ];
-    platforms = platforms.all;
+    changelog = "https://github.com/rordenlab/dcm2niix/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ashgillman rbreslow ];
+    platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch b/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch
index a8f97b434fc7..2e20b9e0fce0 100644
--- a/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch
+++ b/pkgs/applications/science/biology/dcm2niix/dont-fetch-external-libs.patch
@@ -12,14 +12,4 @@ index 9f064eb..fe74df5 100644
      SOURCE_DIR cloudflare-zlib
      BINARY_DIR cloudflare-zlib-build
      CMAKE_ARGS
-diff --git a/SuperBuild/SuperBuild.cmake b/SuperBuild/SuperBuild.cmake
-index 2a0a956..81354a7 100644
---- a/SuperBuild/SuperBuild.cmake
-+++ b/SuperBuild/SuperBuild.cmake
-@@ -1,6 +1,1 @@
--# Check if git exists
--find_package(Git)
--if(NOT GIT_FOUND)
--    message(FATAL_ERROR "Cannot find Git. Git is required for Superbuild")
--endif()
  
diff --git a/pkgs/applications/science/biology/dcm2niix/dont-use-git.patch b/pkgs/applications/science/biology/dcm2niix/dont-use-git.patch
new file mode 100644
index 000000000000..897d333bc4bf
--- /dev/null
+++ b/pkgs/applications/science/biology/dcm2niix/dont-use-git.patch
@@ -0,0 +1,11 @@
+diff --git a/SuperBuild/SuperBuild.cmake b/SuperBuild/SuperBuild.cmake
+index 2a0a956..81354a7 100644
+--- a/SuperBuild/SuperBuild.cmake
++++ b/SuperBuild/SuperBuild.cmake
+@@ -1,6 +1,1 @@
+-# Check if git exists
+-find_package(Git)
+-if(NOT GIT_FOUND)
+-    message(FATAL_ERROR "Cannot find Git. Git is required for Superbuild")
+-endif()
+ 
