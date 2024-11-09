From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: satty segfaults after updating nixpkgs
Date: Sat, 09 Nov 2024 14:19:50 +0000
Message-ID: <354080.c2466236511@nixpkgs.nixlore.dev>
In-Reply-To: <354080@nixpkgs.nixlore.dev>
References: <354080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354080#issuecomment-2466236511
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same issue with a GTK4 app `tangram` after updating from 807e9154dcb16384b1b765ebe9cd2bba2ac287fd to 4aa36568d413aca0ea84a1684d2d46f55dbabad7. Disabling `hardware.amdgpu.amdvlk.enable` indeed makes the app run normally.

Running `WAYLAND_DEBUG=1 re.sonny.Tangram` crashes to these logs:

```javascript
...
[1593048.820] {Default Queue}  -> xdg_activation_v1#20.get_activation_token(new id xdg_activation_token_v1#69)
[1593048.823]  -> xdg_activation_token_v1#69.set_serial(0, wl_seat#36)
[1593048.826]  -> xdg_activation_token_v1#69.commit()
[1593048.857] {Display Queue} wl_display#1.error(wl_drm#61, 0, "wl_drm.create_prime_buffer is not implemented")
Gdk-Message: 21:06:16.145: Error 71 (Protocol error) dispatching to Wayland display.
```

Seems related to these reported issues:
- https://github.com/GPUOpen-Drivers/AMDVLK/issues/351
- https://gitlab.gnome.org/GNOME/gtk/-/issues/7056
