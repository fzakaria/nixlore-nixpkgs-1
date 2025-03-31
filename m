From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: enable browser support
Date: Mon, 31 Mar 2025 07:24:14 +0000
Message-ID: <394827.patch.524f72128956@nixpkgs.nixlore.dev>
In-Reply-To: <394827@nixpkgs.nixlore.dev>
References: <394827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394827/commits/524f7212895650431bad1cb7e650f05106d3e184
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #393177
---
 .../applications/video/obs-studio/default.nix | 30 ++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 3087efa89c00..62e02381c134 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -6,6 +6,7 @@
   ninja,
   nv-codec-headers-12,
   fetchFromGitHub,
+  fetchpatch,
   addDriverRunpath,
   autoAddDriverRunpath,
   cudaSupport ? config.cudaSupport,
@@ -38,7 +39,7 @@
   alsa-lib,
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
-  browserSupport ? false, # FIXME: broken
+  browserSupport ? true,
   libcef,
   pciutils,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
@@ -84,6 +85,33 @@ stdenv.mkDerivation (finalAttrs: {
     # Lets obs-browser build against CEF 90.1.0+
     ./Enable-file-access-and-universal-access-for-file-URL.patch
     ./fix-nix-plugin-path.patch
+    # TODO: remove when CHROME_VERSION_BUILD(libcef) >= 6367
+    (fetchpatch {
+      name = "Check-source-validity-before-attempting-to-log-rende.patch";
+      url = "https://github.com/obsproject/obs-browser/pull/478.patch";
+      revert = true;
+      stripLen = 1;
+      extraPrefix = "plugins/obs-browser/";
+      hash = "sha256-mQVhK4r8LlK2F9/jlDHA1V6M29mAfxWAU/VsMXYNrhU=";
+    })
+    # TODO: remove when CHROME_VERSION_BUILD(libcef) >= 6367
+    (fetchpatch {
+      name = "Print-browser-source-renderer-crashes-to-OBS-log.patch";
+      url = "https://github.com/obsproject/obs-browser/pull/475.patch";
+      revert = true;
+      stripLen = 1;
+      extraPrefix = "plugins/obs-browser/";
+      hash = "sha256-ha77OYpWn57JovPNE+izyDOB/2KlF3qWVv/PGEgyu84=";
+    })
+    # TODO: remove when CHROME_VERSION_BUILD(libcef) >= 6367
+    (fetchpatch {
+      name = "Log-error-if-CefInitialize-fails.patch.patch";
+      url = "https://github.com/obsproject/obs-browser/pull/477.patch";
+      revert = true;
+      stripLen = 1;
+      extraPrefix = "plugins/obs-browser/";
+      hash = "sha256-MMLFQtpWjfpti/38qEcOuXr1L3s1MPRHjuaZCjNmvt0=";
+    })
   ];
 
   nativeBuildInputs =
