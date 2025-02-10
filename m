From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.moviepy: fix build on darwin
Date: Mon, 10 Feb 2025 18:17:25 +0000
Message-ID: <380962.patch.ac650b639992@nixpkgs.nixlore.dev>
In-Reply-To: <380962@nixpkgs.nixlore.dev>
References: <380962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380962/commits/ac650b6399926f733f3db637d93228abe8776b7d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/moviepy/default.nix        | 63 +++++++++++--------
 1 file changed, 37 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index 4665e1f9bca5..81b45f7fdeff 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -1,24 +1,32 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  decorator,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  decorator,
   imageio,
   imageio-ffmpeg,
-  matplotlib,
   numpy,
   proglog,
   python-dotenv,
-  pytest-timeout,
-  pytestCheckHook,
-  pythonOlder,
   requests,
+  tqdm,
+
+  # optional-dependencies
+  matplotlib,
   scikit-image,
   scikit-learn,
   scipy,
-  setuptools,
-  tqdm,
   yt-dlp,
+
+  # tests
+  pytest-timeout,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -26,8 +34,6 @@ buildPythonPackage rec {
   version = "2.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "Zulko";
     repo = "moviepy";
@@ -69,20 +75,25 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "moviepy" ];
 
-  disabledTests = [
-    # stalls
-    "test_doc_examples"
-    # video orientation mismatch, 0 != 180
-    "test_PR_529"
-    # video orientation [1920, 1080] != [1080, 1920]
-    "test_ffmpeg_parse_video_rotation"
-    "test_correct_video_rotation"
-    # media duration mismatch: assert 230.0 == 30.02
-    "test_ffmpeg_parse_infos_decode_file"
-    # Failed: DID NOT RAISE <class 'OSError'>
-    "test_ffmpeg_resize"
-    "test_ffmpeg_stabilize_video"
-  ];
+  disabledTests =
+    [
+      # stalls
+      "test_doc_examples"
+      # video orientation mismatch, 0 != 180
+      "test_PR_529"
+      # video orientation [1920, 1080] != [1080, 1920]
+      "test_ffmpeg_parse_video_rotation"
+      "test_correct_video_rotation"
+      # media duration mismatch: assert 230.0 == 30.02
+      "test_ffmpeg_parse_infos_decode_file"
+      # Failed: DID NOT RAISE <class 'OSError'>
+      "test_ffmpeg_resize"
+      "test_ffmpeg_stabilize_video"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Failed: Timeout >30.0s
+      "test_issue_1682"
+    ];
 
   disabledTestPaths = [
     "tests/test_compositing.py"
@@ -93,11 +104,11 @@ buildPythonPackage rec {
     "tests/test_videotools.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Video editing with Python";
     homepage = "https://zulko.github.io/moviepy/";
-    changelog = "https://github.com/Zulko/moviepy/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.mit;
+    changelog = "https://github.com/Zulko/moviepy/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
