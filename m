From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Tue, 26 Mar 2024 11:36:34 +0000
Message-ID: <296824.rc1539055678@nixpkgs.nixlore.dev>
In-Reply-To: <296824.rc1537783306@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.rc1537783306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1539055678
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
> @@ -52,12 +38,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      xcbutilwm
>      gtkmm3
>      gtk-layer-shell
>    ];
>  
> -  mesonFlags = [ "--sysconfdir /etc" ];
> +  mesonFlags = [
> +    # plugins in submodule, packaged individually

I move `cairo`(cairo, also propagate pixman-1),`pango` (pango, pangocairo), `wayland`(wayland-server), `wlroots`, `wf-config` to `propagatedBuildInputs` now, they explicitly requested propagation in wayfire.pc

```
Requires: cairo, pango, pangocairo, wayland-server, pixman-1, wlroots, wf-config
```

Furthermore `libGL`/`xcbutilwm`/`libxkbcommon`  is likely to need to be propagation, some header files of wayfire refer to these libraries, maybe we need to confirm with the upstream whether it needs to be propagated
