From: "arexon" <arexonreal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mcpelauncher-client: fix hard-coded paths
Date: Mon, 12 May 2025 22:00:26 +0000
Message-ID: <406591.patch.2687373009f8@nixpkgs.nixlore.dev>
In-Reply-To: <406591@nixpkgs.nixlore.dev>
References: <406591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406591/commits/2687373009f869bfe82f553572bde3e8caddef7d
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df24baa5c3873a1b46d027bd7868b1964c3ded5c)
---
 pkgs/by-name/mc/mcpelauncher-client/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index b9181d3d18ec..dba7dc1539e9 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   clangStdenv,
+  stdenv,
   fetchFromGitHub,
   fetchpatch,
   cmake,
@@ -18,6 +19,8 @@
   withQtWebview ? true,
   withQtErrorWindow ? true,
   fetchzip,
+  zenity,
+  xdg-utils,
 }:
 
 # gcc doesn't support __has_feature
@@ -51,6 +54,16 @@ clangStdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Path hard-coded paths.
+  postPatch = lib.optionalString stdenv.isLinux ''
+    substituteInPlace mcpelauncher-client/src/jni/main_activity.cpp \
+      --replace-fail /usr/bin/xdg-open ${xdg-utils}/bin/xdg-open \
+      --replace-fail /usr/bin/zenity ${zenity}/bin/zenity
+
+    substituteInPlace file-picker/src/file_picker_zenity.cpp \
+      --replace-fail /usr/bin/zenity ${zenity}/bin/zenity
+  '';
+
   # FORTIFY_SOURCE breaks libc_shim and the project will fail to compile
   hardeningDisable = [ "fortify" ];
 
