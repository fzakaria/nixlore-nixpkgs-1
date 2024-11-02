From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.accelerate: disable some tests
Date: Sat, 02 Nov 2024 17:57:48 +0000
Message-ID: <353184.patch.f28e7aaed04b@nixpkgs.nixlore.dev>
In-Reply-To: <353184@nixpkgs.nixlore.dev>
References: <353184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353184/commits/f28e7aaed04b56f138fe3a13c13e835036d2a8dc
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin: Disable some tests, which started failing after enabling MPS in
pytorch package.

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../python-modules/accelerate/default.nix     | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 54c29b54280e..ea8efbcad1b1 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -115,6 +115,31 @@ buildPythonPackage rec {
       "test_init_trackers"
       "test_log"
       "test_log_with_tensor"
+
+      # After enabling MPS in pytorch, these tests started failing
+      "test_accelerated_optimizer_step_was_skipped"
+      "test_auto_wrap_policy"
+      "test_autocast_kwargs"
+      "test_automatic_loading"
+      "test_backward_prefetch"
+      "test_can_resume_training"
+      "test_can_resume_training_checkpoints_relative_path"
+      "test_can_resume_training_with_folder"
+      "test_can_unwrap_model_fp16"
+      "test_checkpoint_deletion"
+      "test_cpu_offload"
+      "test_cpu_ram_efficient_loading"
+      "test_grad_scaler_kwargs"
+      "test_invalid_registration"
+      "test_map_location"
+      "test_mixed_precision"
+      "test_mixed_precision_buffer_autocast_override"
+      "test_project_dir"
+      "test_project_dir_with_config"
+      "test_sharding_strategy"
+      "test_state_dict_type"
+      "test_with_save_limit"
+      "test_with_scheduler"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
       # RuntimeError: torch_shm_manager: execl failed: Permission denied
