From: "postcert" <postcert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sun, 16 Jun 2024 17:36:43 +0000
Message-ID: <285941.c2171781953@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2171781953
X-GitHub-Login: postcert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you share the error you are hitting on wayland? It wont launch for me on wayland (or maybe it's my gpu) in 4.2 and I'm wondering if it is a similar issue.
> 
> ```
> 
> Godot Engine v4.2.2.stable.mono.nixpkgs.15073afe3 - https://godotengine.org
> DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
> Vulkan API 1.3.277 - Forward+ - Using Vulkan Device #0: NVIDIA - NVIDIA GeForce GTX 1060 6GB
> WARNING: Invalid pipelines cache header.
>      at: _load_pipeline_cache (drivers/vulkan/rendering_device_vulkan.cpp:9229)
>  
> free(): invalid pointer
> Aborted (core dumped)
> ```

I've actually been using a modified version of your `flake.nix` from Thrive to mess with Godot + RL Agents.
I've really just added a few dependencies under `# Runtime Deps` but it's working on my NV 3070 + Vulkan or OpenGL under Wayland. Hopefully it can help or I can provide further environment information.

One possible thing is my `nix-ld` is absolutely polluted as I copied in everything from [nixos appimage](https://github.com/NixOS/nixpkgs/blob/3030f185ba6a4bf4f18b87f345f104e6a6961f34/pkgs/build-support/appimage/default.nix#L95-L212) into the `.libraries` pkg list.

Here is the flake and I've also just recreated it to ensure that it's still currently working, was able to load the editor and kick off an rl-agent run with a viewer. Also on nixos unstable and had just updated my system's flake yesterday.
https://gist.github.com/postcert/e38bef0431bf813abcf79e9ae8129bdb

** Noticed it was running under OpenGL when directly loading the editor (lot's of flickering) but after setting the render manually I can confirm Vulkan is working as well. (Hadn't touched this flake in a minute and forgot  vulkan was being set in my rl-agent script)
```
❯ godot4-mono --rendering-method forward_plus
Godot Engine v4.2.2.stable.mono.nixpkgs.15073afe3 - https://godotengine.org
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
Vulkan API 1.3.277 - Forward+ - Using Vulkan Device #0: NVIDIA - NVIDIA GeForce RTX 3070
```
