From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_20: use stable URL for GYP patches
Date: Thu, 19 Jun 2025 22:03:10 +0000
Message-ID: <418276.patch.fd4c9ca8b635@nixpkgs.nixlore.dev>
In-Reply-To: <418276@nixpkgs.nixlore.dev>
References: <418276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418276/commits/fd4c9ca8b6358e6c7eaac1b182703d9eab0a42ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 998e9f0161736542459b3099accd5ced79716ef9)
---
 pkgs/development/web/nodejs/gyp-patches.nix | 24 +++++++++++++--------
 pkgs/development/web/nodejs/v22.nix         | 15 +++++--------
 2 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
index 67a2a2a12844..9b8f98f0630f 100644
--- a/pkgs/development/web/nodejs/gyp-patches.nix
+++ b/pkgs/development/web/nodejs/gyp-patches.nix
@@ -1,22 +1,28 @@
-{ fetchpatch2 }:
+{
+  lib,
+  fetchpatch2,
+  patch_npm ? true,
+  patch_tools ? true,
+}:
 let
-  name = "gyp-darwin-sandbox.patch";
-  url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch";
+  url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch?full_index=1";
 in
-[
+lib.optionals patch_tools ([
   # Fixes builds with Nix sandbox on Darwin for gyp.
   # See https://github.com/NixOS/nixpkgs/issues/261820
   # and https://github.com/nodejs/gyp-next/pull/216
   (fetchpatch2 {
-    inherit name url;
-    hash = "sha256-l8FzgLq9CbVJCkXfnTyDQ+vXKCz65wpaffE74oSU+kY=";
+    inherit url;
+    hash = "sha256-iV9qvj0meZkgRzFNur2v1jtLZahbqvSJ237NoM8pPZc=";
     stripLen = 1;
     extraPrefix = "tools/gyp/";
   })
+])
+++ lib.optionals patch_npm ([
   (fetchpatch2 {
-    inherit name url;
-    hash = "sha256-UVUn4onXfJgFoAdApLAbliiBgM9rxDdIo53WjFryoBI=";
+    inherit url;
+    hash = "sha256-1iyeeAprmWpmLafvOOXW45iZ4jWFSloWJxQ0reAKBOo=";
     stripLen = 1;
     extraPrefix = "deps/npm/node_modules/node-gyp/gyp/";
   })
-]
+])
diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index f850d04d575d..5a23b348221f 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -14,6 +14,10 @@ let
     inherit openssl;
     python = python3;
   };
+
+  gypPatches = callPackage ./gyp-patches.nix {
+    patch_tools = false;
+  };
 in
 buildNodejs {
   inherit enableNpm;
@@ -44,6 +48,7 @@ buildNodejs {
         hash = "sha256-hSTLljmVzYmc3WAVeRq9EPYluXGXFeWVXkykufGQPVw=";
       })
     ]
+    ++ gypPatches
     ++ [
       ./configure-armv6-vfpv2.patch
       ./disable-darwin-v8-system-instrumentation-node19.patch
@@ -58,15 +63,5 @@ buildNodejs {
         hash = "sha256-k3h8mPgvaIYGAkGmaL+ix7kUnyLw4/PF7wXMAWrPMXo=";
         revert = true;
       })
-      # Fixes builds with Nix sandbox on Darwin for gyp.
-      # See https://github.com/NixOS/nixpkgs/issues/261820
-      # and https://github.com/nodejs/gyp-next/pull/216
-      (fetchpatch2 {
-        name = "gyp-darwin-sandbox.patch";
-        url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch?full_index=1";
-        hash = "sha256-1iyeeAprmWpmLafvOOXW45iZ4jWFSloWJxQ0reAKBOo=";
-        stripLen = 1;
-        extraPrefix = "deps/npm/node_modules/node-gyp/gyp/";
-      })
     ];
 }
