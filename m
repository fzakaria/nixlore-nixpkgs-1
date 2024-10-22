From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 06:18:47 +0000
Message-ID: <350098.c2428351552@nixpkgs.nixlore.dev>
In-Reply-To: <350098@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#issuecomment-2428351552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am about to push the following which I think is better:
```diff
index 3de94a2a99f1..676c46295095 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -162,22 +162,34 @@ buildPythonPackage rec {
     })
   ];

+  env = {
+    # https://github.com/wandb/wandb/blob/v0.18.5/hatch_build.py#L37-L47
+
+    # Prevent the install script to try building and embedding the `gpu_stats` binary in the wheel.
+    # It will be patched within the `wandb-core` source code.
+    WANDB_BUILD_SKIP_GPU_STATS = true;
+
+    # Prevent the install script to try building and embedding the `wandb-core` binary in the wheel.
+    # It will be patched within the `wandb` source code.
+    WANDB_BUILD_UNIVERSAL = true;
+  };
+
   # We manually compile those two dependencies and inject their path to bypass their build scripts
   postPatch = ''
-    substituteInPlace hatch_build.py \
-      --replace-fail \
-        'output = pathlib.Path("wandb", "bin", "wandb-core")' \
-        'return ["${lib.getExe wandb-core}"]' \
-      --replace-fail \
-        'output = pathlib.Path("wandb", "bin", "gpu_stats")' \
-        'return ["${lib.getExe gpu-stats}"]'
-
     substituteInPlace wandb/util.py \
       --replace-fail \
         'bin_path = pathlib.Path(__file__).parent / "bin" / "wandb-core"' \
         'bin_path = pathlib.Path("${lib.getExe wandb-core}")'
   '';
```

Indeed, currently I am still "embedding" the `gpu_stats` and `wandb-core` binaries in the wheel (which is not needed).
