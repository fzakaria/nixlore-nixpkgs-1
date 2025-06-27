From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Fri, 27 Jun 2025 00:27:35 +0000
Message-ID: <406675.c3010867240@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3010867240
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrisportela - seems like we're on the same path. What/how did you set the env vars to? I'm thinking vllm might work better if I/we give it its own derivation. 

For future readers who want to get it to build at least I:

- checked out `nixpkgs` @ 497681876754e8b9ed5772b050187292707bd818
- patched out the einops check like so 

```
diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
index 5c967063d45e..bfbdfe2d01c2 100644
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@ -8,7 +8,6 @@
   numpy,
   parameterized,
   pillow,
-  pytestCheckHook,
   pythonOlder,
   torch,
 }:
@@ -35,7 +34,6 @@ buildPythonPackage rec {
     numpy
     parameterized
     pillow
-    pytestCheckHook
     torch
   ];
```

- used @chrisportela's build command to set the cudaCapabilities to 8.6 (I'm building for 3090, and otherwise the build fails if I build for all cuda versions) 

- (upgraded to 128Gb ram/ peak usage is ~80 IIRC) 
- Got vllm to build but with logging level debug it says it can't find `NVML`
