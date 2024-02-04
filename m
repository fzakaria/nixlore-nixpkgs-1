From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Sun, 04 Feb 2024 21:07:08 +0000
Message-ID: <286341.rc1477438295@nixpkgs.nixlore.dev>
In-Reply-To: <286341.patch.83045befd368@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev> <286341.patch.83045befd368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#discussion_r1477438295
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -58,19 +59,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    zlib
> +  ] ++ lib.optionals x11Support [
> +    libXrandr
> +    libglvnd
> +    libxcb
>      vulkan-loader
>      wayland
>      xfce.xfconf

this needs to be wrapped in a linux check.. it's broken on darwin.
