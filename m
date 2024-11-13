From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] {edencommon,fbthrift,fizz,folly,wangle,watchman}: bump to `fmt_9`
Date: Wed, 13 Nov 2024 00:17:49 +0000
Message-ID: <355554.patch.420518375ea1@nixpkgs.nixlore.dev>
In-Reply-To: <355554@nixpkgs.nixlore.dev>
References: <355554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355554/commits/420518375ea1a2ba8529598c30154c7699d5a595
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the version used by upstream. The latest releases use `fmt_11`,
but bumping them turned out to be too much CMake hell for my tastes
right now.
---
 pkgs/development/libraries/edencommon/default.nix | 4 ++--
 pkgs/development/libraries/fbthrift/default.nix   | 4 ++--
 pkgs/development/libraries/fizz/default.nix       | 4 ++--
 pkgs/development/libraries/folly/default.nix      | 6 +++---
 pkgs/development/libraries/wangle/default.nix     | 4 ++--
 pkgs/development/tools/watchman/default.nix       | 4 ++--
 6 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/edencommon/default.nix b/pkgs/development/libraries/edencommon/default.nix
index ce26bc6f7125..224bbb1632b7 100644
--- a/pkgs/development/libraries/edencommon/default.nix
+++ b/pkgs/development/libraries/edencommon/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , boost
 , cmake
-, fmt_8
+, fmt_9
 , folly
 , glog
 , gtest
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glog
     folly
-    fmt_8
+    fmt_9
     boost
     gtest
   ];
diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
index 04bce085c088..548b70880287 100644
--- a/pkgs/development/libraries/fbthrift/default.nix
+++ b/pkgs/development/libraries/fbthrift/default.nix
@@ -8,7 +8,7 @@
 , libsodium
 , fizz
 , flex
-, fmt_8
+, fmt_9
 , folly
 , glog
 , gflags
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     boost
     double-conversion
     fizz
-    fmt_8
+    fmt_9
     folly
     glog
     gflags
diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
index 4c38c54316b7..07044fffdf93 100644
--- a/pkgs/development/libraries/fizz/default.nix
+++ b/pkgs/development/libraries/fizz/default.nix
@@ -6,7 +6,7 @@
 , double-conversion
 , glog
 , lib
-, fmt_8
+, fmt_9
 , zstd
 , gflags
 , libiberty
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   NIX_LDFLAGS = "-lz";
 
   buildInputs = [
-    fmt_8
+    fmt_9
     boost
     double-conversion
     folly
diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 8a601382f8ea..7e3360315d91 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -4,7 +4,7 @@
 , boost
 , cmake
 , double-conversion
-, fmt_8
+, fmt_9
 , gflags
 , glog
 , libevent
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     xz
     zlib
     libunwind
-    fmt_8
+    fmt_9
     zstd
   ] ++ lib.optional stdenv.hostPlatform.isLinux jemalloc;
 
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     # folly-config.cmake, will `find_package` these, thus there should be
     # a way to ensure abi compatibility.
     inherit boost;
-    fmt = fmt_8;
+    fmt = fmt_9;
 
     tests = {
       inherit watchman;
diff --git a/pkgs/development/libraries/wangle/default.nix b/pkgs/development/libraries/wangle/default.nix
index d07145641a70..44772a3ebe2d 100644
--- a/pkgs/development/libraries/wangle/default.nix
+++ b/pkgs/development/libraries/wangle/default.nix
@@ -6,7 +6,7 @@
 , libevent
 , double-conversion
 , glog
-, fmt_8
+, fmt_9
 , gflags
 , openssl
 , fizz
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fmt_8
+    fmt_9
     libsodium
     zlib
     boost
diff --git a/pkgs/development/tools/watchman/default.nix b/pkgs/development/tools/watchman/default.nix
index aa915d89c7fa..da24f6924be7 100644
--- a/pkgs/development/tools/watchman/default.nix
+++ b/pkgs/development/tools/watchman/default.nix
@@ -11,7 +11,7 @@
 , fetchFromGitHub
 , fetchpatch
 , fizz
-, fmt_8
+, fmt_9
 , folly
 , glog
 , gtest
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     glog
     boost
     libevent
-    fmt_8
+    fmt_9
     libsodium
     zlib
     folly
