From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.pytorch-pfn-extras: disable for darwin
Date: Fri, 28 Mar 2025 02:08:29 +0000
Message-ID: <393885.patch.221a0abd6c4a@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885/commits/221a0abd6c4aaf57abf0d77f0791d12f68c073d0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails as follows:

FAILED [...]test_profile_report[json-False] - assert 0.09824439287185668 < 0.02
FAILED [...]test_profile_report[json-lines-True] - assert 0.08942484855651855 < 0.02
FAILED [...]test_profile_report[json-lines-False] - assert 0.07963881492614747 < 0.02
FAILED [...]test_profile_report[yaml-True] - assert 0.09675893783569336 < 0.02
FAILED [...]test_profile_report[yaml-False] - assert 0.14975461959838868 < 0.02
FAILED [...]test_run - assert 7 <= 5.8758

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../python-modules/pytorch-pfn-extras/default.nix         | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 29c448e963ba..fab0a1a49e72 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
       "test_register"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # torch.distributed is not available on darwin
+      # torch.distributed was not available on darwin at one point; revisit
       "test_create_distributed_evaluator"
       "test_distributed_evaluation"
       "test_distributed_evaluator_progress_bar"
@@ -96,7 +96,7 @@ buildPythonPackage rec {
       "tests/pytorch_pfn_extras_tests/dynamo_tests/test_compile.py"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-      # torch.distributed is not available on darwin
+      # torch.distributed was not available on darwin at one point; revisit
       "tests/pytorch_pfn_extras_tests/distributed_tests/test_distributed_validation_sampler.py"
       "tests/pytorch_pfn_extras_tests/nn_tests/parallel_tests/test_distributed.py"
       "tests/pytorch_pfn_extras_tests/profiler_tests/test_record.py"
@@ -116,5 +116,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/pfnet/pytorch-pfn-extras/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ samuela ];
+    badPlatforms = [
+      # test_profile_report is broken on darwin
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
