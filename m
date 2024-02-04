From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Sun, 04 Feb 2024 20:12:07 +0000
Message-ID: <286341.rc1477431494@nixpkgs.nixlore.dev>
In-Reply-To: <286341.patch.83045befd368@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev> <286341.patch.83045befd368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#discussion_r1477431494
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -90,6 +92,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "-DENABLE_VULKAN=NO"
> +    "-DENABLE_WAYLAND=NO"
> +    "-DENABLE_X11=NO"
> +    "-DENABLE_XCB=NO"
> +    "-DENABLE_XCB_RANDR=NO"
> +    "-DENABLE_XFCONF=NO"
> +    "-DENABLE_XFCONF=NO"
> +    "-DENABLE_XRANDR=NO"

Since we are here...

```suggestion
    (lib.cmakeBool "ENABLE_GLX" x11Support)
    (lib.cmakeBool "ENABLE_VULKAN" x11Support)
    (lib.cmakeBool "ENABLE_WAYLAND" x11Support)
    (lib.cmakeBool "ENABLE_X11" x11Support)
    (lib.cmakeBool "ENABLE_XCB" x11Support)
    (lib.cmakeBool "ENABLE_XCB_RANDR" x11Support)
    (lib.cmakeBool "ENABLE_XFCONF" x11Support)
    (lib.cmakeBool "ENABLE_XRANDR" x11Support)
```

P.S.: why xfconf appeared two times?
P.P.S.: why Wayland support depends on X11?
