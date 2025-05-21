From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Wed, 21 May 2025 13:48:13 +0000
Message-ID: <407910.rc2100349777@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2099468812@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2099468812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2100349777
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

> Why are you doing this? This should not at all be necessary.

You are right, my previous test failure was caused by the too old branch rebased on LordGrimmauld:freecad-up, after rebased on master, these test failure should gone without glxindirect.
