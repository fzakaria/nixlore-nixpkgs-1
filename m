From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: unconditionally enable Vulkan and libGL support
Date: Mon, 10 Feb 2025 15:50:54 +0000
Message-ID: <380739.rc1949377699@nixpkgs.nixlore.dev>
In-Reply-To: <380739.rc1948279003@nixpkgs.nixlore.dev>
References: <380739@nixpkgs.nixlore.dev> <380739.rc1948279003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380739#discussion_r1949377699
X-GitHub-Login: K900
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

I think we should be fine, yes. MoltenVK needs to stay conditional on Darwin though.
