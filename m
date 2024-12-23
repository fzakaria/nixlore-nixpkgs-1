From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python312Packages.accelerate: skip torch.compile tests for ROCm
Date: Mon, 23 Dec 2024 16:55:29 +0000
Message-ID: <367695.patch.5b32ae9ab706@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695/commits/5b32ae9ab7066ac3b7ce64399de7e139222f5867
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/accelerate/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 54584ca83e60..34b7632d213d 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -92,8 +92,9 @@ buildPythonPackage rec {
       # set the environment variable, CC, which conflicts with standard environment
       "test_patch_environment_key_exists"
     ]
-    ++ lib.optionals (pythonAtLeast "3.13") [
+    ++ lib.optionals ((pythonAtLeast "3.13") || (torch.rocmSupport or false)) [
       # RuntimeError: Dynamo is not supported on Python 3.13+
+      # OR torch.compile tests broken on torch 2.5 + rocm
       "test_can_unwrap_distributed_compiled_model_keep_torch_compile"
       "test_can_unwrap_distributed_compiled_model_remove_torch_compile"
       "test_convert_to_fp32"
