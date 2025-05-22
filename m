From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Thu, 22 May 2025 13:03:39 +0000
Message-ID: <407910.rc2102510134@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2099468812@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2099468812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2102510134
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlessDisplayHook/package.nix b/pkgs/by-name/he/headlessDisplayHook/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  weston,
> +  fontconfig,
> +  mesa,
> +}:
> +let
> +  glxindirect = runCommand "mesa_glxindirect" { } ''
> +    mkdir -p $out/lib
> +    ln -s ${mesa}/lib/libGLX_mesa.so.0 $out/lib/libGLX_indirect.so.0

xvfb backend has some annoying non-failing error message like

```
Errors from xkbcomp are not fatal to the X server
_FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/misc/
_FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/TTF/
_FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/OTF/
_FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/Type1/
_FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/100dpi/
_FontTransOpen: Unable to Parse address ${prefix}/share/fonts/X11/75dpi/
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Could not resolve keysym XF86RefreshRateToggle
```

How can i reolsve this, or just simply redirect stderr to /dev/null when running xvfb.
