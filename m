From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Fri, 24 Jan 2025 15:58:37 +0000
Message-ID: <376129.c2612864137@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#issuecomment-2612864137
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, I could patch / correct a codepath that makes use of the breaking change in `torchtnt`, then nixpkgs' `torchtnt` can be used.
The diff in question is a 
```diff
--- a/torcheval/tools/module_summary.py
+++ b/torcheval/tools/module_summary.py
@@ -29,7 +29,7 @@ from torch.utils._pytree import PyTree, tree_flatten
 from torch.utils.hooks import RemovableHandle
 
 from torchtnt.utils import Timer
-from torchtnt.utils.version import is_torch_version_geq_1_13
+from torchtnt.utils.version import is_torch_version_geq
 from typing_extensions import Literal
 
 _ATTRIB_TO_COL_HEADER = {
@@ -242,7 +242,7 @@ def _get_module_flops_and_activation_sizes(
     module_kwargs = module_kwargs or {}
     flops_forward = None
     flops_backward = None
-    if not is_torch_version_geq_1_13():
+    if not is_torch_version_geq("1.13.0"):
         warnings.warn(
             "Please install PyTorch 1.13 or higher to compute FLOPs: https://pytorch.org/get-started/locally/"
         )

```
