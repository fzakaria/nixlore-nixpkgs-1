From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gst_all_1.gst-plugins-ugly: Add passthru.tests
Date: Fri, 04 Apr 2025 10:01:54 +0000
Message-ID: <395981.patch.6475c4de9e16@nixpkgs.nixlore.dev>
In-Reply-To: <395981@nixpkgs.nixlore.dev>
References: <395981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395981/commits/6475c4de9e16009ea317c27623d39bbcffbf7137
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that supported overrides build.
---
 pkgs/development/libraries/gstreamer/ugly/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
index 35217da34d98..92c3f14717f4 100644
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/ugly/default.nix
@@ -24,6 +24,7 @@
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   hotdoc,
   directoryListingUpdater,
+  gst-plugins-ugly,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -100,6 +101,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    tests = {
+      lgplOnly = gst-plugins-ugly.override {
+        enableGplPlugins = false;
+      };
+    };
+
     updateScript = directoryListingUpdater { };
   };
 
