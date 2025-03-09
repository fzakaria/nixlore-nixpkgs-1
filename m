From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvisual: drop
Date: Sun, 09 Mar 2025 16:03:32 +0000
Message-ID: <388447.rc1986358778@nixpkgs.nixlore.dev>
In-Reply-To: <388447.rc1986351934@nixpkgs.nixlore.dev>
References: <388447@nixpkgs.nixlore.dev> <388447.rc1986351934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388447#discussion_r1986358778
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -124,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dgl_winsys=${lib.concatStringsSep "," (lib.optional enableX11 "x11" ++ lib.optional enableWayland "wayland" ++ lib.optional enableCocoa "cocoa")}"
>      (lib.mesonEnable "introspection" withIntrospection)
>      (lib.mesonEnable "doc" enableDocumentation)
> +    (lib.mesonEnable "libvisual" false)

Yep, without this line building `gst-plugins-base` fails with
```
Run-time dependency libvisual-0.4 found: NO (tried pkgconfig)

ext/libvisual/meson.build:6:16: ERROR: Dependency "libvisual-0.4" not found, tried pkgconfig
```
