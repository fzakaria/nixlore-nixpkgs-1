From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.16.4 -> 3.16.7
Date: Wed, 14 May 2025 17:13:07 +0000
Message-ID: <406993.r2840939173@nixpkgs.nixlore.dev>
In-Reply-To: <406993@nixpkgs.nixlore.dev>
References: <406993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406993#pullrequestreview-2840939173
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer launch with `--backend auto` (the default) on `Hyprland`:
```
[gamescope] [Error] xdg_backend: Couldn't create Wayland input objects.
[gamescope] [Error] xdg_backend: Failed to initialize input thread
SDL_Vulkan_CreateSurface failed: VK_KHR_wayland_surface extension is not enabled in the Vulkan instance.terminate called without an active exception
```

Manually setting `--backend sdl` works fine.

I have also tested `sway` which works as expected with `--backend auto`.
