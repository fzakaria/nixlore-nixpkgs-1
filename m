From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] ffmpeg: small first attempt
Date: Fri, 17 May 2024 12:01:07 +0000
Message-ID: <312432.patch.02e810b25175@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/02e810b25175cd3ae04eda2ba3411084f0e07bbd
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 24 ++++++++++++-----
 pkgs/development/libraries/ffmpeg/options.nix | 27 +++++++++++++++++++
 2 files changed, 45 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/ffmpeg/options.nix

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 92a28d8a7705..2b72c58ea594 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -33,8 +33,6 @@
 , fetchpatch2
 
   # Feature flags
-, withAlsa ? withHeadlessDeps && stdenv.isLinux # Alsa in/output supporT
-, withAom ? withFullDeps # AV1 reference encoder
 , withAppKit ? withHeadlessDeps && stdenv.isDarwin # Apple AppKit framework
 , withAribcaption ? withFullDeps && lib.versionAtLeast version "6.1" # ARIB STD-B24 Caption Decoder/Renderer
 , withAss ? withHeadlessDeps && stdenv.hostPlatform == stdenv.buildPlatform # (Advanced) SubStation Alpha subtitle rendering
@@ -321,6 +319,8 @@
  *  Testing
  */
 , testers
+
+, configuration ? { }
 }:
 
 /* Maintainer notes:
@@ -338,6 +338,18 @@
 
 let
   inherit (lib) optional optionals optionalString enableFeature versionOlder versionAtLeast;
+  eval = lib.evalModules {
+    modules = [
+      ./options.nix
+      configuration
+      {
+        _module.args = {
+          inherit stdenv;
+        };
+      }
+    ];
+  };
+  inherit (eval) config;
 in
 
 
@@ -531,8 +543,8 @@ stdenv.mkDerivation (finalAttrs: {
     /*
      *  External libraries
      */
-    (enableFeature withAlsa "alsa")
-    (enableFeature withAom "libaom")
+    (enableFeature config.alsa "alsa")
+    (enableFeature config.aom "libaom")
     (enableFeature withAppKit "appkit")
   ] ++ optionals (versionAtLeast version "6.1") [
     (enableFeature withAribcaption "libaribcaption")
@@ -682,8 +694,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals withCudaLLVM [ clang ];
 
   buildInputs = []
-  ++ optionals withAlsa [ alsa-lib ]
-  ++ optionals withAom [ libaom ]
+  ++ optionals config.alsa [ alsa-lib ]
+  ++ optionals config.aom [ libaom ]
   ++ optionals withAppKit [ AppKit ]
   ++ optionals withAribcaption [ libaribcaption ]
   ++ optionals withAss [ libass ]
diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
new file mode 100644
index 000000000000..4df0d06addf2
--- /dev/null
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  config,
+  stdenv,
+  ...
+}:
+
+{
+  options = {
+    headlessDeps = lib.mkOption {
+      default = true;
+      description = "";
+    };
+    fullDeps = lib.mkOption {
+      default = false;
+      description = "";
+    };
+    alsa = lib.mkOption {
+      default = config.headlessDeps && stdenv.isLinux;
+      description = "Alsa in/output support";
+    };
+    aom = lib.mkOption {
+      default = config.fullDeps;
+      description = "AV1 reference encoder";
+    };
+  };
+}
