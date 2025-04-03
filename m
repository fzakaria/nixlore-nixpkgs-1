From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslviewer: refactor
Date: Thu, 03 Apr 2025 19:38:00 +0000
Message-ID: <382417.rc2027626514@nixpkgs.nixlore.dev>
In-Reply-To: <382417.rc2027508680@nixpkgs.nixlore.dev>
References: <382417@nixpkgs.nixlore.dev> <382417.rc2027508680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382417#discussion_r2027626514
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -32,22 +26,24 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
> -    libX11
> -    libXrandr
> -    libXinerama
> -    libXcursor
> -    libXi
> -    libXext
> -    libGLU

To make glfw apps to work in x11 (while  in a wayland session) one needs to do `export XDG_SESSION_TYPE=x11` but now that I test it there (only tested WAYLAND before) I get a segfault.  I will ping you back if I manage to make it run in x11 😞 . The issue is not the missing libX*, they are "inherited" from glfw.
