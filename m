From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: unconditionally enable Vulkan and libGL support
Date: Mon, 10 Feb 2025 01:21:02 +0000
Message-ID: <380739.rc1948298409@nixpkgs.nixlore.dev>
In-Reply-To: <380739.rc1948279003@nixpkgs.nixlore.dev>
References: <380739@nixpkgs.nixlore.dev> <380739.rc1948279003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380739#discussion_r1948298409
X-GitHub-Login: nadiaholmquist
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

I didn't think MoltenVK should have been necessary either, but it fails to build the `qtbase` needed by `qttools` complaining about missing MoltenVK headers (in `src/plugins/platforms/cocoa/qcocoawindow.h`) if it's not passed as input.

Edit: As for libGL, I'm not sure if it actually even matters or not. I know that OpenGL works fine with nixpkgs's Qt 6 so I don't know what giving it libGL would actually change?
