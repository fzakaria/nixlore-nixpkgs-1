From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gymnasium: temporarily disable pygame-related tests
Date: Mon, 04 Mar 2024 08:54:17 +0000
Message-ID: <293194.patch.db1a2b10e307@nixpkgs.nixlore.dev>
In-Reply-To: <293194@nixpkgs.nixlore.dev>
References: <293194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293194/commits/db1a2b10e307536d605a60c45184ca2ef61d8b34
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gymnasium/default.nix      | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index 6e9e33913fb7..e39af456aeae 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -55,7 +55,10 @@ buildPythonPackage rec {
     moviepy
     opencv4
     pybox2d
-    pygame
+    # Currently broken
+    # TODO: uncomment when pygame is fixed
+    # See https://github.com/NixOS/nixpkgs/issues/293186
+    # pygame
     pytestCheckHook
     scipy
   ];
@@ -69,6 +72,32 @@ buildPythonPackage rec {
     "tests/utils/test_save_video.py"
     "tests/wrappers/test_record_video.py"
     "tests/wrappers/test_video_recorder.py"
+
+    # Currently broken
+    # TODO: remove when pygame is fixed
+    # See https://github.com/NixOS/nixpkgs/issues/293186
+    "tests/envs/test_env_implementation.py"
+    "tests/utils/test_play.py"
+  ];
+
+  # Currently broken
+  # TODO: remove when pygame is fixed
+  # See https://github.com/NixOS/nixpkgs/issues/293186
+  disabledTests = [
+    "test_call_async_vector_env"
+    "test_call_sync_vector_env"
+    "test_frame_stack"
+    "test_gray_scale_observation"
+    "test_human_rendering"
+    "test_invalid_input"
+    "test_make_human_rendering"
+    "test_make_render_collection"
+    "test_no_error_warnings"
+    "test_order_enforcing"
+    "test_render_modes"
+    "test_resize_observation"
+    "test_resize_shapes"
+    "test_vector_wrapper_equivalence"
   ];
 
   meta = with lib; {
