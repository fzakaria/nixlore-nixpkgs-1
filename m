From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 11:06:52 +0000
Message-ID: <331491.rc1699962167@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1699962167
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  libXext,
> +  libXfixes,
> +  libXi,
> +  libXinerama,
> +  libXrandr,
> +  libXrender,
> +  zlib,
> +  udev,

Unless I'm mistaken, I think the only required runtime dependencies are those for X11 as the program seems fine without the others (pulseaudio, zlib, udev, ...)

We can also order these for more clarity.

```suggestion
  lib,
  stdenv,
  fetchzip,

  # build deps
  autoPatchelfHook,
  godot3-export-templates,
  godot3-headless,
  copyDesktopItems,
  makeDesktopItem,

  # runtime deps
  libGL,
  libGLU,
  libX11,
  libXcursor,
  libXext,
  libXfixes,
  libXi,
  libXinerama,
  libXrandr,
  libXrender,
```
