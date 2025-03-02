From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Sun, 02 Mar 2025 11:48:37 +0000
Message-ID: <380717.rc1976608103@nixpkgs.nixlore.dev>
In-Reply-To: <380717.patch.03aa4a50071b@nixpkgs.nixlore.dev>
References: <380717@nixpkgs.nixlore.dev> <380717.patch.03aa4a50071b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380717#discussion_r1976608103
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  makeDesktopItem,
> +  imagemagick,
> +  glew110,
> +  SDL,

This uses SDL2 under the hood which makes it work natively with wayland. Also the xwayland version behaves much nicer with regards to fullscreen.

```suggestion
  SDL_compat,
```
