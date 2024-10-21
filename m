From: "g-libardi" <g-libardi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: init at 0-unstable-2024-10-13
Date: Mon, 21 Oct 2024 19:26:07 +0000
Message-ID: <348336.c2427540996@nixpkgs.nixlore.dev>
In-Reply-To: <348336@nixpkgs.nixlore.dev>
References: <348336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348336#issuecomment-2427540996
X-GitHub-Login: g-libardi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem to work for me:
>
> ```
> # nix run github:aucub/nixpkgs/linux-wallpaperengine#linux-wallpaperengine
> [1021/221813.686260:WARNING:resource_util.cc(94)] Please customize CefSettings.root_cache_path for your application. Use of the default value may lead to unintended process singleton behavior.
> Cannot find directory for steam app wallpaper_engine: assets
> terminate called after throwing an instance of 'WallpaperEngine::Assets::CAssetLoadException'
>   what():  Cannot find file : Cannot find directory
> src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> 
> src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> 
> src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> 
> src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> 
> src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> 
> [0100/000000.976815:WARNING:sandbox_linux.cc(400)] InitializeSandbox() called with multiple threads in process gpu-process.
> zsh: IOT instruction (core dumped)  nix run github:aucub/nixpkgs/linux-wallpaperengine#linux-wallpaperengine
> ```
@Steinhagen Actually i do receive this issue too every time i run the pkg, but it works just fine. The problem is that you are just running it without passing any args. Try installing it with `nix profile install` just like i did and then run it as:
`linux-wallpaperengine <workshop_id>`

I know this one from frieren works for sure:
https://steamcommunity.com/sharedfiles/filedetails/?id=3135696887
Be sure to subscribe to it
