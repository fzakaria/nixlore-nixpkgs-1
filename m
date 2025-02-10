From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: unconditionally enable Vulkan and libGL support
Date: Mon, 10 Feb 2025 00:19:39 +0000
Message-ID: <380739.rc1948279003@nixpkgs.nixlore.dev>
In-Reply-To: <380739.patch.2339b13d54b5@nixpkgs.nixlore.dev>
References: <380739@nixpkgs.nixlore.dev> <380739.patch.2339b13d54b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380739#discussion_r1948279003
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
> @@ -163,10 +164,13 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ lib.optionals stdenv.hostPlatform.isMinGW [
> +    ++ lib.optionals vulkanSupport [
>        vulkan-headers
>        vulkan-loader
>      ]
> +    ++ lib.optionals (vulkanSupport && stdenv.hostPlatform.isDarwin) [
> +      moltenvk
> +    ]

`moltenvk` shouldn’t be required on Darwin; `vulkan-loader` hardcodes it.

`vulkan-loader` is apparently available on `platforms.unix ++ platforms.windows`, i.e. everything we can build Qt for. I think we can just make these unconditional and drop the flag, but let’s see what @K900 thinks.

(I’m not sure why OpenGL is conditional on Linux either; I guess it’s downstream of when `libGL` used to be bad to use on Darwin?)
