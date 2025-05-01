From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Thu, 01 May 2025 20:17:19 +0000
Message-ID: <402112.c2845680672@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2845680672
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to test AMD GPU. I've done a simple `nix-review pr 402112` and attempted to run `./results/comfyui-x86_64-linux/bin/comfyui`. Sadly it failed with:
```
INFO:root:Checkpoint files will always be loaded safely.
Checkpoint files will always be loaded safely.
Traceback (most recent call last):
  File "/nix/store/4r8xx8bxzpbj3f4hz90pqmcw1sa534yl-comfyui-unstable-2025-04-26/comfyui", line 137, in <module>
    import execution
  File "/nix/store/4r8xx8bxzpbj3f4hz90pqmcw1sa534yl-comfyui-unstable-2025-04-26/execution.py", line 13, in <module>
    import nodes
  File "/nix/store/4r8xx8bxzpbj3f4hz90pqmcw1sa534yl-comfyui-unstable-2025-04-26/nodes.py", line 22, in <module>
    import comfy.diffusers_load
  File "/nix/store/4r8xx8bxzpbj3f4hz90pqmcw1sa534yl-comfyui-unstable-2025-04-26/comfy/diffusers_load.py", line 3, in <module>
    import comfy.sd
  File "/nix/store/4r8xx8bxzpbj3f4hz90pqmcw1sa534yl-comfyui-unstable-2025-04-26/comfy/sd.py", line 7, in <module>
    from comfy import model_management
  File "/nix/store/4r8xx8bxzpbj3f4hz90pqmcw1sa534yl-comfyui-unstable-2025-04-26/comfy/model_management.py", line 221, in <module>
    total_vram = get_total_memory(get_torch_device()) / (1024 * 1024)
                                  ^^^^^^^^^^^^^^^^^^
  File "/nix/store/4r8xx8bxzpbj3f4hz90pqmcw1sa534yl-comfyui-unstable-2025-04-26/comfy/model_management.py", line 172, in get_torch_device
    return torch.device(torch.cuda.current_device())
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hiqgkklj0aqm8jvdgz79ykvhqzdqxy70-python3-3.12.9-env/lib/python3.12/site-packages/torch/cuda/__init__.py", line 940, in current_device
    _lazy_init()
  File "/nix/store/hiqgkklj0aqm8jvdgz79ykvhqzdqxy70-python3-3.12.9-env/lib/python3.12/site-packages/torch/cuda/__init__.py", line 310, in _lazy_init
    raise AssertionError("Torch not compiled with CUDA enabled")
AssertionError: Torch not compiled with CUDA enabled
```
