From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision: add report-url.patch
Date: Thu, 09 Jan 2025 03:57:57 +0000
Message-ID: <372283.patch.f74d9a3c8ded@nixpkgs.nixlore.dev>
In-Reply-To: <372283@nixpkgs.nixlore.dev>
References: <372283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372283/commits/f74d9a3c8ded80a97785a8f4ddb4afeee67b5818
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/en/envision-unwrapped/package.nix      |  6 ++++++
 pkgs/by-name/en/envision-unwrapped/report-url.patch | 13 +++++++++++++
 pkgs/by-name/en/envision/package.nix                |  6 +++++-
 3 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/en/envision-unwrapped/report-url.patch

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index 8f77829a7ea9..1f810cd00c69 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -29,6 +29,9 @@
   versionCheckHook,
   wrapGAppsHook4,
   zlib,
+
+  # Patches to improve the user experience for the wrapper package.
+  withWrapperPatches ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./support-headless-cli.patch
+  ]
+  ++ lib.optionals withWrapperPatches [
+    ./report-url.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/en/envision-unwrapped/report-url.patch b/pkgs/by-name/en/envision-unwrapped/report-url.patch
new file mode 100644
index 000000000000..221b07fe08ba
--- /dev/null
+++ b/pkgs/by-name/en/envision-unwrapped/report-url.patch
@@ -0,0 +1,13 @@
+diff --git a/src/ui/app.rs b/src/ui/app.rs
+index 77edeeb..4b598f6 100644
+--- a/src/ui/app.rs
++++ b/src/ui/app.rs
+@@ -567,7 +567,7 @@ impl AsyncComponent for App {
+                             if install_missing_widget.is_some() {
+                                 "\n\nYou can install them with the following command:"
+                             } else {
+-                                ""
++                                "\n\nPlease report this at https://github.com/NixOS/nixpkgs/issues/358664"
+                             }
+                         )),
+                         install_missing_widget.as_ref(),
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 830615a493de..a6c0dc80b5ff 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -17,7 +17,11 @@ buildFHSEnv {
   # TODO: I'm pretty suspicious of this list of additional required dependencies. Are they all really needed?
   targetPkgs =
     pkgs:
-    [ pkgs.envision-unwrapped ]
+    [
+      (pkgs.envision-unwrapped.override {
+        withWrapperPatches = true;
+      })
+    ]
     ++ (with pkgs; [
       stdenv.cc.libc
       gcc
