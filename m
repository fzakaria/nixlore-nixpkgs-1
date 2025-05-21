From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Wed, 21 May 2025 03:36:23 +0000
Message-ID: <402112.c2896461560@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2896461560
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice one @scd31, excited for this!

I just tried running it locally, but ran into cuda errors:
```
[mindtree@minddesk:~]$ nix run github:scd31/nixpkgs/add-comfyui#comfyui
ERROR:root:Failed to create input directory
INFO:root:Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
INFO:root:Adding extra search path clip /var/lib/comfyui/models/clip
Adding extra search path clip /var/lib/comfyui/models/clip
INFO:root:Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
INFO:root:Adding extra search path configs /var/lib/comfyui/models/configs
Adding extra search path configs /var/lib/comfyui/models/configs
INFO:root:Adding extra search path controlnet /var/lib/comfyui/models/controlnet
Adding extra search path controlnet /var/lib/comfyui/models/controlnet
INFO:root:Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
INFO:root:Adding extra search path embeddings /var/lib/comfyui/models/embeddings
Adding extra search path embeddings /var/lib/comfyui/models/embeddings
INFO:root:Adding extra search path loras /var/lib/comfyui/models/loras
Adding extra search path loras /var/lib/comfyui/models/loras
INFO:root:Adding extra search path style_models /var/lib/comfyui/models/style_models
Adding extra search path style_models /var/lib/comfyui/models/style_models
INFO:root:Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
INFO:root:Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
INFO:root:Adding extra search path vae /var/lib/comfyui/models/vae
Adding extra search path vae /var/lib/comfyui/models/vae
INFO:root:Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
INFO:root:Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
INFO:root:Adding extra search path clip /var/lib/comfyui/models/clip
Adding extra search path clip /var/lib/comfyui/models/clip
INFO:root:Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
INFO:root:Adding extra search path configs /var/lib/comfyui/models/configs
Adding extra search path configs /var/lib/comfyui/models/configs
INFO:root:Adding extra search path controlnet /var/lib/comfyui/models/controlnet
Adding extra search path controlnet /var/lib/comfyui/models/controlnet
INFO:root:Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
INFO:root:Adding extra search path embeddings /var/lib/comfyui/models/embeddings
Adding extra search path embeddings /var/lib/comfyui/models/embeddings
INFO:root:Adding extra search path loras /var/lib/comfyui/models/loras
Adding extra search path loras /var/lib/comfyui/models/loras
INFO:root:Adding extra search path style_models /var/lib/comfyui/models/style_models
Adding extra search path style_models /var/lib/comfyui/models/style_models
INFO:root:Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
INFO:root:Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
INFO:root:Adding extra search path vae /var/lib/comfyui/models/vae
Adding extra search path vae /var/lib/comfyui/models/vae
INFO:root:Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
INFO:root:Setting output directory to: /var/lib/comfyui/output
Setting output directory to: /var/lib/comfyui/output
INFO:root:Setting input directory to: /var/lib/comfyui/input
Setting input directory to: /var/lib/comfyui/input
INFO:root:Checkpoint files will always be loaded safely.
Checkpoint files will always be loaded safely.
Traceback (most recent call last):
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/comfyui", line 137, in <module>
    import execution
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/execution.py", line 13, in <module>
    import nodes
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/nodes.py", line 22, in <module>
    import comfy.diffusers_load
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/comfy/diffusers_load.py", line 3, in <module>
    import comfy.sd
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/comfy/sd.py", line 7, in <module>
    from comfy import model_management
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/comfy/model_management.py", line 221, in <module>
    total_vram = get_total_memory(get_torch_device()) / (1024 * 1024)
                                  ^^^^^^^^^^^^^^^^^^
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/comfy/model_management.py", line 172, in get_torch_device
    return torch.device(torch.cuda.current_device())
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/61ajs3rqhzm6z0rl65d76c6bn56wrf97-python3-3.12.10-env/lib/python3.12/site-packages/torch/cuda/__init__.py", line 1026, in current_device
    _lazy_init()
  File "/nix/store/61ajs3rqhzm6z0rl65d76c6bn56wrf97-python3-3.12.10-env/lib/python3.12/site-packages/torch/cuda/__init__.py", line 363, in _lazy_init
    raise AssertionError("Torch not compiled with CUDA enabled")
AssertionError: Torch not compiled with CUDA enabled
```
Guessing this might be because I have an AMD GPU (6900XT), so I don't want to block this... but any ideas for getting this working? I wonder if comfy supports ROCM :thinking:
```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source`
```
EDIT: Ah just read the thread above properly and noticed it doesn't look trivial. No worries.

EDIT2: Hmm with the `--cpu` flag it fails with a different `<frozen os>` error :thinking:
```
[mindtree@minddesk:~]$ nix run github:scd31/nixpkgs/add-comfyui#comfyui -- --cpu
ERROR:root:Failed to create input directory
INFO:root:Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
INFO:root:Adding extra search path clip /var/lib/comfyui/models/clip
Adding extra search path clip /var/lib/comfyui/models/clip
INFO:root:Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
INFO:root:Adding extra search path configs /var/lib/comfyui/models/configs
Adding extra search path configs /var/lib/comfyui/models/configs
INFO:root:Adding extra search path controlnet /var/lib/comfyui/models/controlnet
Adding extra search path controlnet /var/lib/comfyui/models/controlnet
INFO:root:Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
INFO:root:Adding extra search path embeddings /var/lib/comfyui/models/embeddings
Adding extra search path embeddings /var/lib/comfyui/models/embeddings
INFO:root:Adding extra search path loras /var/lib/comfyui/models/loras
Adding extra search path loras /var/lib/comfyui/models/loras
INFO:root:Adding extra search path style_models /var/lib/comfyui/models/style_models
Adding extra search path style_models /var/lib/comfyui/models/style_models
INFO:root:Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
INFO:root:Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
INFO:root:Adding extra search path vae /var/lib/comfyui/models/vae
Adding extra search path vae /var/lib/comfyui/models/vae
INFO:root:Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
INFO:root:Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
Adding extra search path checkpoints /var/lib/comfyui/models/checkpoints
INFO:root:Adding extra search path clip /var/lib/comfyui/models/clip
Adding extra search path clip /var/lib/comfyui/models/clip
INFO:root:Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
Adding extra search path clip_vision /var/lib/comfyui/models/clip_vision
INFO:root:Adding extra search path configs /var/lib/comfyui/models/configs
Adding extra search path configs /var/lib/comfyui/models/configs
INFO:root:Adding extra search path controlnet /var/lib/comfyui/models/controlnet
Adding extra search path controlnet /var/lib/comfyui/models/controlnet
INFO:root:Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
Adding extra search path diffusion_models /var/lib/comfyui/models/diffusion_models
INFO:root:Adding extra search path embeddings /var/lib/comfyui/models/embeddings
Adding extra search path embeddings /var/lib/comfyui/models/embeddings
INFO:root:Adding extra search path loras /var/lib/comfyui/models/loras
Adding extra search path loras /var/lib/comfyui/models/loras
INFO:root:Adding extra search path style_models /var/lib/comfyui/models/style_models
Adding extra search path style_models /var/lib/comfyui/models/style_models
INFO:root:Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
Adding extra search path text_encoders /var/lib/comfyui/models/text_encoders
INFO:root:Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
Adding extra search path upscale_models /var/lib/comfyui/models/upscale_models
INFO:root:Adding extra search path vae /var/lib/comfyui/models/vae
Adding extra search path vae /var/lib/comfyui/models/vae
INFO:root:Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
Adding extra search path vae_approx /var/lib/comfyui/models/vae_approx
INFO:root:Setting output directory to: /var/lib/comfyui/output
Setting output directory to: /var/lib/comfyui/output
INFO:root:Setting input directory to: /var/lib/comfyui/input
Setting input directory to: /var/lib/comfyui/input
INFO:root:Checkpoint files will always be loaded safely.
Checkpoint files will always be loaded safely.
INFO:root:Total VRAM 64197 MB, total RAM 64197 MB
Total VRAM 64197 MB, total RAM 64197 MB
INFO:root:pytorch version: 2.7.0
pytorch version: 2.7.0
INFO:root:Set vram state to: DISABLED
Set vram state to: DISABLED
INFO:root:Device: cpu
Device: cpu
INFO:root:Using sub quadratic optimization for attention, if you have memory or speed issues try using: --use-split-cross-attention
Using sub quadratic optimization for attention, if you have memory or speed issues try using: --use-split-cross-attention
INFO:root:Python version: 3.12.10 (main, Apr  8 2025, 11:35:47) [GCC 14.2.1 20250322]
Python version: 3.12.10 (main, Apr  8 2025, 11:35:47) [GCC 14.2.1 20250322]
INFO:root:ComfyUI version: 0.3.30
ComfyUI version: 0.3.30
INFO:root:Setting temp directory to: /var/lib/comfyui/temp/temp
Setting temp directory to: /var/lib/comfyui/temp/temp
Traceback (most recent call last):
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/comfyui", line 308, in <module>
    event_loop, _, start_all_func = start_comfyui()
                                    ^^^^^^^^^^^^^^^
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/comfyui", line 268, in start_comfyui
    prompt_server = server.PromptServer(asyncio_loop)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/server.py", line 156, in __init__
    self.user_manager = UserManager()
                        ^^^^^^^^^^^^^
  File "/nix/store/g1fpw6nrws6qbs0hbjysbjf82lzs0wml-comfyui-0-unstable-2025-04-26/app/user_manager.py", line 39, in __init__
    os.makedirs(user_directory, exist_ok=True)
  File "<frozen os>", line 215, in makedirs
  File "<frozen os>", line 225, in makedirs
PermissionError: [Errno 13] Permission denied: '/var/lib/comfyui'
```
