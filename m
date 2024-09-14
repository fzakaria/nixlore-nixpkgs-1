From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.accelerate: fix darwin build
Date: Sat, 14 Sep 2024 16:15:37 +0000
Message-ID: <341872.patch.34484d7d0fb2@nixpkgs.nixlore.dev>
In-Reply-To: <341872@nixpkgs.nixlore.dev>
References: <341872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341872/commits/34484d7d0fb26f59ee606e3169d8d3e825d212dd
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/accelerate/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 9b143bd3a121..59c33900ddcc 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -104,6 +104,12 @@ buildPythonPackage rec {
     ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
       # RuntimeError: torch_shm_manager: execl failed: Permission denied
       "CheckpointTest"
+      "test_accelerate_test" # RuntimeError: 'accelerate-launch
+      "test_init_trackers" # AttributeError: module 'torch.distributed' has no attribute 'is_initialized'"
+      "test_log" # AttributeError: module 'torch.distributed' has no attribute 'is_initialized'"
+      "test_log_with_tensor" # AttributeError: module 'torch.distributed' has no attribute 'is_initialized'"
+      "test_init_trackers" # AttributeError: module 'torch.distributed' has no attribute 'is_initialized'"
+      "test_log" # AttributeError: module 'torch.distributed' has no attribute 'is_initialized"
     ];
 
   disabledTestPaths = lib.optionals (!(stdenv.isLinux && stdenv.isx86_64)) [
