From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadered: unbreak
Date: Sun, 09 Mar 2025 15:12:17 +0000
Message-ID: <388448.patch.e0b77214333e@nixpkgs.nixlore.dev>
In-Reply-To: <388448@nixpkgs.nixlore.dev>
References: <388448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388448/commits/e0b77214333ed4655fc198b03f38d556f0b36086
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-treewide-add-missing-includes.patch  | 50 +++++++++++++++++++
 pkgs/by-name/sh/shadered/package.nix          |  4 +-
 2 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sh/shadered/0001-treewide-add-missing-includes.patch

diff --git a/pkgs/by-name/sh/shadered/0001-treewide-add-missing-includes.patch b/pkgs/by-name/sh/shadered/0001-treewide-add-missing-includes.patch
new file mode 100644
index 000000000000..b158ea8b2d0b
--- /dev/null
+++ b/pkgs/by-name/sh/shadered/0001-treewide-add-missing-includes.patch
@@ -0,0 +1,50 @@
+From aa6c313d2d677f6abf0e4f2c71437a289982fcb2 Mon Sep 17 00:00:00 2001
+From: Zane van Iperen <zane@zanevaniperen.com>
+Date: Mon, 10 Mar 2025 00:04:56 +0900
+Subject: [PATCH] treewide: add missing includes
+
+---
+ libs/cppdap/include/dap/any.h     | 1 +
+ libs/cppdap/src/io.cpp            | 1 +
+ src/SHADERed/Engine/AudioPlayer.h | 1 +
+ 3 files changed, 3 insertions(+)
+
+diff --git a/libs/cppdap/include/dap/any.h b/libs/cppdap/include/dap/any.h
+index 187ca5d..2ca0063 100644
+--- a/libs/cppdap/include/dap/any.h
++++ b/libs/cppdap/include/dap/any.h
+@@ -18,6 +18,7 @@
+ #include "typeinfo.h"
+ 
+ #include <assert.h>
++#include <stdint.h>
+ 
+ namespace dap {
+ 
+diff --git a/libs/cppdap/src/io.cpp b/libs/cppdap/src/io.cpp
+index 3ee972e..b4133e5 100644
+--- a/libs/cppdap/src/io.cpp
++++ b/libs/cppdap/src/io.cpp
+@@ -21,6 +21,7 @@
+ #include <cstring>  // strlen
+ #include <deque>
+ #include <mutex>
++#include <string>
+ 
+ namespace {
+ 
+diff --git a/src/SHADERed/Engine/AudioPlayer.h b/src/SHADERed/Engine/AudioPlayer.h
+index 7085699..7512d5d 100644
+--- a/src/SHADERed/Engine/AudioPlayer.h
++++ b/src/SHADERed/Engine/AudioPlayer.h
+@@ -2,6 +2,7 @@
+ #include <misc/miniaudio.h>
+ #include <string>
+ #include <string.h>
++#include <cstdint>
+ 
+ namespace ed {
+ 	namespace eng {
+-- 
+2.48.1
+
diff --git a/pkgs/by-name/sh/shadered/package.nix b/pkgs/by-name/sh/shadered/package.nix
index ff9d322b9854..da866ea6b716 100644
--- a/pkgs/by-name/sh/shadered/package.nix
+++ b/pkgs/by-name/sh/shadered/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     repo = pname;
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "0drf8wwx0gcmi22jq2yyjy7ppxynfq172wqakchscm313j248fjr";
+    hash = "sha256-WTpEhBxhVKYhmwpzcQJ21vd7j5feCyyFiJU90DlHLjc=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./install_path_fix.patch
+    ./0001-treewide-add-missing-includes.patch
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
@@ -47,6 +48,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dfranx/SHADERed";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ Scriptkiddi ];
-    broken = true;
   };
 }
