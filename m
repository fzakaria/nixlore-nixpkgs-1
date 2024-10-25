From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytorch-pfn-extras: disable failing test on darwin
Date: Fri, 25 Oct 2024 11:20:49 +0000
Message-ID: <351147.patch.8860a31a6e6a@nixpkgs.nixlore.dev>
In-Reply-To: <351147@nixpkgs.nixlore.dev>
References: <351147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351147/commits/8860a31a6e6a9905d78780330d8b2f4c6144e25a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch-pfn-extras/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 60d03910bcfb..602e9a4d85cb 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -70,6 +70,9 @@ buildPythonPackage rec {
       "test_create_distributed_evaluator"
       "test_distributed_evaluation"
       "test_distributed_evaluator_progress_bar"
+
+      # RuntimeError: Dynamo is not supported on darwin (BackendCompilerFailed)
+      "test_compile_with_optimizer"
     ];
 
   disabledTestPaths =
