From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shimmy: 2.0.1 -> 2.1.0
Date: Sat, 12 Dec 2026 00:34:55 +0000
Message-ID: <601102.patch.bd1830501386@nixpkgs.nixlore.dev>
In-Reply-To: <601102@nixpkgs.nixlore.dev>
References: <601102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601102/commits/bd183050138689b688b18248fde588fa41f1f712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Shimmy/compare/v2.0.1...v2.1.0

Changelog: https://github.com/Farama-Foundation/Shimmy/releases/tag/v2.1.0
---
 .../python-modules/shimmy/default.nix         | 26 +++++--------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/shimmy/default.nix b/pkgs/development/python-modules/shimmy/default.nix
index d807cb51fb98..c5e7923057a7 100644
--- a/pkgs/development/python-modules/shimmy/default.nix
+++ b/pkgs/development/python-modules/shimmy/default.nix
@@ -12,7 +12,6 @@
 
   # tests
   ale-py,
-  bsuite,
   dm-control,
   gym,
   imageio,
@@ -22,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shimmy";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Shimmy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vMVvD/UNzGs6igYskQ/L+yt0v5kdjOVal0sfaTkirsU=";
+    hash = "sha256-wpsF9hBFW3Vk4moVvpg8IRo1AV8OWOF3osxRymPHJUM=";
   };
 
   build-system = [
@@ -45,7 +44,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     ale-py
-    bsuite
     dm-control
     gym
     imageio
@@ -62,25 +60,13 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Require network access
-    "test_check_env[bsuite/mnist_noise-v0]"
-    "test_check_env[bsuite/mnist_scale-v0]"
-    "test_check_env[bsuite/mnist-v0]"
-    "test_existing_env"
-    "test_loading_env"
-    "test_pickle[bsuite/mnist-v0]"
-    "test_seeding[bsuite/mnist_noise-v0]"
-    "test_seeding[bsuite/mnist_scale-v0]"
-    "test_seeding[bsuite/mnist-v0]"
-    "test_seeding"
-
-    # RuntimeError: std::exception
+    # dm_control tests crash (RuntimeError: std::exception) or hang in the sandbox
     "test_check_env"
-    "test_seeding[dm_control/quadruped-escape-v0]"
+    "test_render_height_widths"
     "test_rendering_camera_id"
-    "test_rendering_multiple_cameras"
     "test_rendering_depth"
-    "test_render_height_widths"
+    "test_rendering_multiple_cameras"
+    "test_seeding"
   ];
 
   meta = {
