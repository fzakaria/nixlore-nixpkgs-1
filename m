From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] taskflow: modernize
Date: Tue, 15 Oct 2024 05:01:34 +0000
Message-ID: <348681.patch.866ecd3def48@nixpkgs.nixlore.dev>
In-Reply-To: <348681@nixpkgs.nixlore.dev>
References: <348681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348681/commits/866ecd3def487d5b923f1b6c61451783b92387b8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/taskflow/default.nix            | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/taskflow/default.nix b/pkgs/development/libraries/taskflow/default.nix
index f76fd5dae410..1a110fe0885a 100644
--- a/pkgs/development/libraries/taskflow/default.nix
+++ b/pkgs/development/libraries/taskflow/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, substituteAll
-, doctest
-, cmake
+{
+  cmake,
+  doctest,
+  fetchFromGitHub,
+  lib,
+  replaceVars,
+  stdenv,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,8 +19,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    (substituteAll {
-      src = ./unvendor-doctest.patch;
+    (replaceVars ./unvendor-doctest.patch {
       inherit doctest;
     })
   ];
@@ -40,9 +40,11 @@ stdenv.mkDerivation rec {
   meta = {
     description = "General-purpose Parallel and Heterogeneous Task Programming System";
     homepage = "https://taskflow.github.io/";
-    changelog = let
-      release = lib.replaceStrings ["."] ["-"] version;
-    in "https://taskflow.github.io/taskflow/release-${release}.html";
+    changelog =
+      let
+        release = lib.replaceStrings [ "." ] [ "-" ] version;
+      in
+      "https://taskflow.github.io/taskflow/release-${release}.html";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ dotlambda ];
