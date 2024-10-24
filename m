From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.imageio: disable failing test
Date: Thu, 24 Oct 2024 03:32:34 +0000
Message-ID: <350832.patch.464344156d32@nixpkgs.nixlore.dev>
In-Reply-To: <350832@nixpkgs.nixlore.dev>
References: <350832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350832/commits/464344156d32f320beafc520288df2e1ba6cdff6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imageio/default.nix        | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index 0c489b5c30d2..8ce6d5d4f4ec 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   isPyPy,
   substituteAll,
 
@@ -98,15 +97,21 @@ buildPythonPackage rec {
     "tests/test_swf.py"
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Segmentation fault
-    "test_bayer_write"
-    # RuntimeError: No valid H.264 encoder was found with the ffmpeg installation
-    "test_writer_file_properly_closed"
-    "test_writer_pixelformat_size_verbose"
-    "test_writer_ffmpeg_params"
-    "test_reverse_read"
-  ];
+  disabledTests =
+    [
+      # Pillow 11.0.0 compat
+      # https://github.com/imageio/imageio/issues/1104
+      "test_gif"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Segmentation fault
+      "test_bayer_write"
+      # RuntimeError: No valid H.264 encoder was found with the ffmpeg installation
+      "test_writer_file_properly_closed"
+      "test_writer_pixelformat_size_verbose"
+      "test_writer_ffmpeg_params"
+      "test_reverse_read"
+    ];
 
   meta = {
     description = "Library for reading and writing a wide range of image, video, scientific, and volumetric data formats";
