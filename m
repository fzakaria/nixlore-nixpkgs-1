From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gst_all_1.gst-plugins-bad: Add passthru.tests
Date: Fri, 04 Apr 2025 10:01:52 +0000
Message-ID: <395981.patch.fd477b5e86ac@nixpkgs.nixlore.dev>
In-Reply-To: <395981@nixpkgs.nixlore.dev>
References: <395981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395981/commits/fd477b5e86acd1c63175422d5bc18146184f0c4b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that supported overrides build.
---
 .../development/libraries/gstreamer/bad/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index e8f850f32f1b..59d421cd227e 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -112,6 +112,7 @@
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   hotdoc,
   guiSupport ? true,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -410,6 +411,18 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false; # fails 20 out of 58 tests, expensive
 
   passthru = {
+    tests = {
+      full = gst-plugins-bad.override {
+        enableZbar = true;
+        faacSupport = true;
+        opencvSupport = true;
+      };
+
+      lgplOnly = gst-plugins-bad.override {
+        enableGplPlugins = false;
+      };
+    };
+
     updateScript = directoryListingUpdater { };
   };
 
