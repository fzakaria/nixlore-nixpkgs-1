From: "Magnus Bergmark" <me@mange.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-emoji: 4.1.0 -> 4.2.0
Date: Fri, 11 Dec 2026 12:25:16 +0000
Message-ID: <600768.patch.b96822792efc@nixpkgs.nixlore.dev>
In-Reply-To: <600768@nixpkgs.nixlore.dev>
References: <600768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600768/commits/b96822792efc8397027ba3e3e021bfdb17c906b8
X-GitHub-Login: Mange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed patch that does not apply anymore. The rofi-emoji project now
supports overriding the Rofi plugin dir with an option to the
`configure` script, so it is no longer needed.

New dependency: autoconf-archive
---
 .../0001-Patch-plugindir-to-output.patch      | 25 -------------------
 pkgs/by-name/ro/rofi-emoji/package.nix        | 11 ++++----
 2 files changed, 6 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/ro/rofi-emoji/0001-Patch-plugindir-to-output.patch

diff --git a/pkgs/by-name/ro/rofi-emoji/0001-Patch-plugindir-to-output.patch b/pkgs/by-name/ro/rofi-emoji/0001-Patch-plugindir-to-output.patch
deleted file mode 100644
index 9b9479b1b49a..000000000000
--- a/pkgs/by-name/ro/rofi-emoji/0001-Patch-plugindir-to-output.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 695e7a441fc28b874e65917fe2c0059b5b8ca749 Mon Sep 17 00:00:00 2001
-From: Cole Helbling <cole.e.helbling@outlook.com>
-Date: Sat, 28 Mar 2020 23:46:03 -0700
-Subject: [PATCH] Patch plugindir to output
-
----
- configure.ac | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/configure.ac b/configure.ac
-index 75e476f..cb1ddf7 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -55,7 +55,7 @@ PKG_CHECK_MODULES([glib],     [glib-2.0 >= 2.40 gio-unix-2.0 gmodule-2.0 ])
- PKG_CHECK_MODULES([cairo],    [cairo])
- PKG_CHECK_MODULES([rofi],     [rofi])
- 
--[rofi_PLUGIN_INSTALL_DIR]="`$PKG_CONFIG --variable=pluginsdir rofi`"
-+[rofi_PLUGIN_INSTALL_DIR]="`echo $out/lib/rofi`"
- AC_SUBST([rofi_PLUGIN_INSTALL_DIR])
- 
- LT_INIT([disable-static])
--- 
-2.25.1
-
diff --git a/pkgs/by-name/ro/rofi-emoji/package.nix b/pkgs/by-name/ro/rofi-emoji/package.nix
index 7a4b63576ef2..6f94f0a669a3 100644
--- a/pkgs/by-name/ro/rofi-emoji/package.nix
+++ b/pkgs/by-name/ro/rofi-emoji/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
 
   autoreconfHook,
+  autoconf-archive,
   pkg-config,
 
   cairo,
@@ -25,18 +26,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rofi-emoji";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "Mange";
     repo = "rofi-emoji";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Amaz+83mSPue+pjZq/pJiCxu5QczYvmJk6f96eraaK8=";
+    hash = "sha256-PrL/fF+ss1D1RMmJD5ezdxYOew9OlY5jMfa9A1yV1VM=";
   };
 
-  patches = [
-    # Look for plugin-related files in $out/lib/rofi
-    ./0001-Patch-plugindir-to-output.patch
+  configureFlags = [
+    "--with-rofi-plugindir=${placeholder "out"}/lib/rofi"
   ];
 
   postFixup = ''
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
+    autoconf-archive
     pkg-config
     makeWrapper
   ];
