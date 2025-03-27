From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_65/66]_python3.pkgs.gst-python:_1.24.10_=E2=86=92_1.26.0?=
Date: Thu, 27 Mar 2025 16:32:19 +0000
Message-ID: <393771.patch.b854a959e333@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/b854a959e333657372191bfc7d36e7c282ae3963
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update https://gstreamer.freedesktop.org/releases/1.26/
- Format expression
- Add `updateScript`

(cherry picked from commit 0e136003a008c775e2e4d74b9ce668931bbb43cb)
---
 .../python-modules/gst-python/default.nix     | 34 ++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 8b744206d148..4713fa320f27 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchurl,
+  fetchpatch,
   meson,
   ninja,
 
@@ -11,11 +12,12 @@
   gobject-introspection,
   gst_all_1,
   isPy3k,
+  directoryListingUpdater,
 }:
 
 buildPythonPackage rec {
   pname = "gst-python";
-  version = "1.24.10";
+  version = "1.26.0";
 
   format = "other";
 
@@ -25,10 +27,21 @@ buildPythonPackage rec {
   ];
 
   src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-python/${pname}-${version}.tar.xz";
-    hash = "sha256-E1vPi28UaLwx5WYECf6O04EJ8B3sRHQ1FKovprOGMwk";
+    url = "https://gstreamer.freedesktop.org/src/gst-python/gst-python-${version}.tar.xz";
+    hash = "sha256-5QRqBdd6uxVnGtAc0ZCNF9YuWgb114Qb5DQq3io/uNs=";
   };
 
+  patches = [
+    # Fix segfault with PyGObject>=3.52.0
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/8653
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/e430b469451d264169eaff57c3291c0c2f1295c2.patch";
+      stripLen = 3;
+      extraPrefix = "";
+      hash = "sha256-keBZk9Unoqc9w+0RZJbiQq0T7rEaO3c7RMr2Kqy2mno=";
+    })
+  ];
+
   # Python 2.x is not supported.
   disabled = !isPy3k;
 
@@ -42,21 +55,34 @@ buildPythonPackage rec {
     gst_all_1.gst-plugins-base
   ];
 
+  buildInputs = [
+    # for gstreamer-analytics-1.0
+    gst_all_1.gst-plugins-bad
+  ];
+
   propagatedBuildInputs = [
     gst_all_1.gst-plugins-base
     pygobject3
   ];
 
+  checkInputs = [
+    gst_all_1.gst-rtsp-server
+  ];
+
   mesonFlags = [
     "-Dpygi-overrides-dir=${placeholder "out"}/${python.sitePackages}/gi/overrides"
     # Exec format error during configure
-    "-Dpython=${python.pythonOnBuildForHost.interpreter}"
+    "-Dpython-exe=${python.pythonOnBuildForHost.interpreter}"
   ];
 
   # TODO: Meson setup hook does not like buildPythonPackage
   # https://github.com/NixOS/nixpkgs/issues/47390
   installCheckPhase = "meson test --print-errorlogs";
 
+  passthru = {
+    updateScript = directoryListingUpdater { };
+  };
+
   meta = with lib; {
     homepage = "https://gstreamer.freedesktop.org";
     description = "Python bindings for GStreamer";
