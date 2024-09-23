From: "Logan Evans" <loevans@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow abseil-cpp to cross compile to windows
Date: Mon, 23 Sep 2024 22:30:46 +0000
Message-ID: <344079.patch.e5bc7c7e9ee6@nixpkgs.nixlore.dev>
In-Reply-To: <344079@nixpkgs.nixlore.dev>
References: <344079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344079/commits/e5bc7c7e9ee66bf9b8dfb8700ac6b1aa390c3e15
X-GitHub-Login: LoganEvans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a build input to include windows pthreads when the host
platform is windows.

There are two basic ways to allow cross compiling to windows -- this
method allows the abseil code to run `#include <pthread.h>`.

An alternative (not used here) approach would be to rely on the `_WIN32`
precompiler directive. The abseil code is designed to not import
pthread.h when that symbol is defined. However, this definition is not
currently preserved from the mingw compiler. It's not clear what fix
would enable this approach.
---
 pkgs/development/libraries/abseil-cpp/202301.nix | 5 ++++-
 pkgs/development/libraries/abseil-cpp/202401.nix | 5 ++++-
 pkgs/development/libraries/abseil-cpp/202407.nix | 5 ++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202301.nix b/pkgs/development/libraries/abseil-cpp/202301.nix
index 62d98d77a38f..a44f3e631ff7 100644
--- a/pkgs/development/libraries/abseil-cpp/202301.nix
+++ b/pkgs/development/libraries/abseil-cpp/202301.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cmake
 , gtest
+, windows
 , static ? stdenv.hostPlatform.isStatic
 , cxxStandard ? null
 }:
@@ -36,7 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ gtest ];
+  buildInputs = [
+    gtest
+  ] ++ lib.optionals stdenv.hostPlatform.isWindows [ windows.mingw_w64_pthreads ];
 
   meta = with lib; {
     description = "Open-source collection of C++ code designed to augment the C++ standard library";
diff --git a/pkgs/development/libraries/abseil-cpp/202401.nix b/pkgs/development/libraries/abseil-cpp/202401.nix
index ad5417d6eb62..83924323452c 100644
--- a/pkgs/development/libraries/abseil-cpp/202401.nix
+++ b/pkgs/development/libraries/abseil-cpp/202401.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cmake
 , gtest
+, windows
 , static ? stdenv.hostPlatform.isStatic
 , cxxStandard ? null
 }:
@@ -30,7 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ gtest ];
+  buildInputs = [
+    gtest
+  ] ++ lib.optionals stdenv.hostPlatform.isWindows [ windows.mingw_w64_pthreads ];
 
   meta = {
     description = "Open-source collection of C++ code designed to augment the C++ standard library";
diff --git a/pkgs/development/libraries/abseil-cpp/202407.nix b/pkgs/development/libraries/abseil-cpp/202407.nix
index 49e18c271e64..1920478973fc 100644
--- a/pkgs/development/libraries/abseil-cpp/202407.nix
+++ b/pkgs/development/libraries/abseil-cpp/202407.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cmake
 , gtest
+, windows
 , static ? stdenv.hostPlatform.isStatic
 , cxxStandard ? null
 }:
@@ -30,7 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ gtest ];
+  buildInputs = [
+    gtest
+  ] ++ lib.optionals stdenv.hostPlatform.isWindows [ windows.mingw_w64_pthreads ];
 
   meta = {
     description = "Open-source collection of C++ code designed to augment the C++ standard library";
