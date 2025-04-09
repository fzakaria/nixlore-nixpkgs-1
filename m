From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: 2.5 -> 2.6
Date: Wed, 09 Apr 2025 19:32:03 +0000
Message-ID: <397456.patch.9edbaf79b3b0@nixpkgs.nixlore.dev>
In-Reply-To: <397456@nixpkgs.nixlore.dev>
References: <397456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397456/commits/9edbaf79b3b082cb0ceaba42ac39562ad94aff23
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/cemu-project/Cemu/releases/tag/v2.6
Diff: https://github.com/cemu-project/Cemu/compare/v2.5...v2.6
---
 .../ce/cemu/0001-glslang-cmake-target.patch       | 13 -------------
 pkgs/by-name/ce/cemu/package.nix                  | 15 ++++-----------
 2 files changed, 4 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/ce/cemu/0001-glslang-cmake-target.patch

diff --git a/pkgs/by-name/ce/cemu/0001-glslang-cmake-target.patch b/pkgs/by-name/ce/cemu/0001-glslang-cmake-target.patch
deleted file mode 100644
index af0426bf7d60..000000000000
--- a/pkgs/by-name/ce/cemu/0001-glslang-cmake-target.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/Cafe/CMakeLists.txt.orig b/src/Cafe/CMakeLists.txt
-index 91d257b..cff779a 100644
---- a/src/Cafe/CMakeLists.txt
-+++ b/src/Cafe/CMakeLists.txt
-@@ -545,7 +545,7 @@ target_link_libraries(CemuCafe PRIVATE
-	Boost::nowide
-	CURL::libcurl
-	fmt::fmt
--	glslang::SPIRV
-+	glslang::glslang
-	ih264d
-	OpenSSL::Crypto
-	OpenSSL::SSL
diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 28c90ea1d828..29a354635a6c 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -7,7 +7,6 @@
   cubeb,
   curl,
   fetchFromGitHub,
-  fetchpatch,
   fmt_9,
   gamemode,
   glm,
@@ -45,20 +44,20 @@ let
     src = fetchFromGitHub {
       owner = "ocornut";
       repo = "imgui";
-      rev = "v${version}";
+      tag = "v${version}";
       hash = "sha256-J4gz4rnydu8JlzqNC/OIoVoRcgeFd6B1Qboxu5drOKY=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cemu";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "cemu-project";
     repo = "Cemu";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-JBd5ntU1fFDvQpNbfP63AQANzuQTdfd4dfB29/BN5LM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YO3rMhlBZ5fGu0ceAFB0R3owFuSobx39faWL9EUFwAM=";
   };
 
   patches = [
@@ -66,12 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     # > The following imported targets are referenced, but are missing:
     # > SPIRV-Tools-opt
     ./0000-spirv-tools-opt-cmakelists.patch
-    ./0001-glslang-cmake-target.patch
-    (fetchpatch {
-      name = "fix-building-against-boost-187.patch";
-      url = "https://github.com/cemu-project/Cemu/commit/2b0cbf7f6b6c34c748585d255ee7756ff592a502.patch";
-      hash = "sha256-jHB/9MWZ/oNfUgZtxtgkSN/OnRARSuGVfXFFB9ldDpI=";
-    })
     ./0002-cemu-imgui.patch
   ];
 
