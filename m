From: "Markus Scherer" <markus.f.scherer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] souffle: 2.4.1 -> 2.5
Date: Mon, 24 Mar 2025 15:45:09 +0000
Message-ID: <392748.patch.6e78716a8c48@nixpkgs.nixlore.dev>
In-Reply-To: <392748@nixpkgs.nixlore.dev>
References: <392748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392748/commits/6e78716a8c4885dbc73bdff7826d40f6f47142df
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

additionally anticipate patch to fix build on darwin
---
 pkgs/by-name/so/souffle/includes.patch |  6 +++---
 pkgs/by-name/so/souffle/package.nix    | 10 ++++++++--
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/souffle/includes.patch b/pkgs/by-name/so/souffle/includes.patch
index 3e37641a6cab..edc5f07432fe 100644
--- a/pkgs/by-name/so/souffle/includes.patch
+++ b/pkgs/by-name/so/souffle/includes.patch
@@ -1,13 +1,13 @@
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 946a1f8..bc60339 100644
+index c2ce37bf2..ee15e47f7 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -428,7 +428,7 @@ set(SOUFFLE_COMPILED_RELEASE_CXX_FLAGS ${CMAKE_CXX_FLAGS_RELEASE})
+@@ -448,7 +448,7 @@ set(SOUFFLE_COMPILED_RELEASE_CXX_FLAGS ${CMAKE_CXX_FLAGS_RELEASE})
  set(SOUFFLE_COMPILED_DEBUG_CXX_FLAGS ${CMAKE_CXX_FLAGS_DEBUG})
  get_target_property(SOUFFLE_COMPILED_DEFS compiled COMPILE_DEFINITIONS)
  get_target_property(SOUFFLE_COMPILED_OPTS compiled COMPILE_OPTIONS)
 -get_target_property(SOUFFLE_COMPILED_INCS compiled INCLUDE_DIRECTORIES)
 +set(SOUFFLE_COMPILED_INCS PLACEHOLDER_FOR_INCLUDES_THAT_ARE_SET_BY_NIXPKGS)
+ get_property(SOUFFLE_COMPILED_LINK_OPTS TARGET compiled PROPERTY LINK_OPTIONS)
  
  set(SOUFFLE_COMPILED_LIBS "")
- set(SOUFFLE_COMPILED_RPATHS "")
diff --git a/pkgs/by-name/so/souffle/package.nix b/pkgs/by-name/so/souffle/package.nix
index 8f359360ebf4..7e15221d6856 100644
--- a/pkgs/by-name/so/souffle/package.nix
+++ b/pkgs/by-name/so/souffle/package.nix
@@ -17,6 +17,7 @@
   makeWrapper,
   python3,
   callPackage,
+  fetchpatch,
 }:
 
 let
@@ -27,18 +28,23 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "souffle";
-  version = "2.4.1";
+  version = "2.5";
 
   src = fetchFromGitHub {
     owner = "souffle-lang";
     repo = "souffle";
     rev = version;
-    sha256 = "sha256-U3/1iNOLFzuXiBsVDAc5AXnK4F982Uifp18jjFNUv2o=";
+    sha256 = "sha256-Umfeb1pGAeK5K3QDRD/labC6IJLsPPJ73ycsAV4yPNM=";
   };
 
   patches = [
     ./threads.patch
     ./includes.patch
+    (fetchpatch {
+      name = "replace-copy-assignment.patch";
+      url = "https://github.com/souffle-lang/souffle/commit/73ebe789ec21772a0c5558639606354bfc3bcbd1.patch";
+      hash = "sha256-L9SK3Dh2cRwxKfEckUSiGGTDsWIZ5B8hoYYcslJpZl4=";
+    })
   ];
 
   hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "strictoverflow" ];
