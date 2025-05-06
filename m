From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_gst-plugins-base:_add_passthrough_test_for_X?= =?utf-8?q?=E2=80=90free_configuration?=
Date: Tue, 06 May 2025 17:45:08 +0000
Message-ID: <404695.patch.4a783f60ea58@nixpkgs.nixlore.dev>
In-Reply-To: <404695@nixpkgs.nixlore.dev>
References: <404695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404695/commits/4a783f60ea584a2a9e56ae6f4fa48d1eba85339a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/base/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index e497f0c4ffc4..4a8ff36eaa46 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -46,6 +46,7 @@
   hotdoc,
   directoryListingUpdater,
   apple-sdk_gstreamer,
+  gst-plugins-base,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -191,9 +192,12 @@ stdenv.mkDerivation (finalAttrs: {
     waylandEnabled = enableWayland;
 
     updateScript = directoryListingUpdater { };
-  };
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      gst-plugins-base-nox = gst-plugins-base.override { enableX11 = false; };
+    };
+  };
 
   meta = with lib; {
     description = "Base GStreamer plug-ins and helper libraries";
