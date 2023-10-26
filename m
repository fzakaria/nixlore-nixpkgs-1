From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] beets{,-unstable}: support extraNativeBuildInputs
Date: Thu, 26 Oct 2023 21:04:52 +0000
Message-ID: <263650.patch.4f2859fd38a7@nixpkgs.nixlore.dev>
In-Reply-To: <263650@nixpkgs.nixlore.dev>
References: <263650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263650/commits/4f2859fd38a74cb264fea922efeebb11ba2fc36d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix  | 3 ++-
 pkgs/tools/audio/beets/default.nix | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index b47138d2415f..37faff29c728 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -27,6 +27,7 @@
 , pluginOverrides ? { }
 , disableAllPlugins ? false
 , disabledTests ? []
+, extraNativeBuildInputs ? []
 
   # tests
 , runCommand
@@ -71,7 +72,7 @@ python3Packages.buildPythonApplication {
   nativeBuildInputs = [
     gobject-introspection
     sphinxHook
-  ];
+  ] ++ extraNativeBuildInputs;
 
   buildInputs = [
   ] ++ (with gst_all_1; [
diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 0723a2764e8d..c6b99978fe38 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -2,6 +2,7 @@
 , callPackage
 , fetchFromGitHub
 , fetchpatch
+, python3Packages
 }:
 /*
 ** To customize the enabled beets plugins, use the pluginOverrides input to the
@@ -20,6 +21,7 @@ lib.makeExtensible (self: {
   beets = self.beets-stable;
 
   beets-stable = callPackage ./common.nix rec {
+    inherit python3Packages;
     version = "1.6.0";
     src = fetchFromGitHub {
       owner = "beetbox";
@@ -59,6 +61,7 @@ lib.makeExtensible (self: {
   beets-minimal = self.beets.override { disableAllPlugins = true; };
 
   beets-unstable = callPackage ./common.nix {
+    inherit python3Packages;
     version = "unstable-2023-07-05";
     src = fetchFromGitHub {
       owner = "beetbox";
