From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangohud: missing libX11.so
Date: Thu, 29 May 2025 04:49:55 +0000
Message-ID: <411956.c2918286222@nixpkgs.nixlore.dev>
In-Reply-To: <411956@nixpkgs.nixlore.dev>
References: <411956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411956#issuecomment-2918286222
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it looks like this is the same problem as in https://github.com/NixOS/nixpkgs/issues/347777. MangoHud is designed to use the libraries from the context of the running application. We don't hardcode libraries like `libX11` because there could be incompatibilities with whatever version the game loads.

In this case vkcube doesn't statically link `libX11.so` (it dynamically links using `XLIB_LIBRARY`), so it won't be available to MangoHud:

https://github.com/KhronosGroup/Vulkan-Tools/blob/60b640cb931814fcc6dabe4fc61f4738c56579f6/cube/xlib_loader.h#L76

When I try though, I'm still get the overlay anway: 
```shell
> XDG_DATA_DIRS= nix shell github:NixOS/nixpkgs/62b852f6c6742134ade1abdd2a21685fd617a291#mangohud github:NixOS/nixpkgs/62b852f6c6742134ade1abdd2a21685fd617a291#vulkan-tools -c sh -c 'mangohud vkcube'
Selected WSI platform: xcb
Selected GPU 0: Intel(R) Iris(R) Xe Graphics (TGL GT2), type: IntegratedGpu
[2025-05-29 00:02:01.435] [MANGOHUD] [error] [loader_x11.cpp:19] Failed to open 64bit libX11.so.6: libX11.so.6: cannot open shared object file: No such file or directory
[2025-05-29 00:02:01.435] [MANGOHUD] [error] [shared_x11.cpp:23] X11 loader failed to load
```

![Image](https://github.com/user-attachments/assets/2dc7b2db-21d7-42dc-92a0-db7bca0e0834)

Are you running in an X-only session? I'm using niri with xwayland-satellite.
