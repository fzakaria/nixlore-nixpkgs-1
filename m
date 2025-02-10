From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: unconditionally enable Vulkan and libGL support
Date: Mon, 10 Feb 2025 10:42:52 +0000
Message-ID: <380739.rc1948818913@nixpkgs.nixlore.dev>
In-Reply-To: <380739.rc1948279003@nixpkgs.nixlore.dev>
References: <380739@nixpkgs.nixlore.dev> <380739.rc1948279003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380739#discussion_r1948818913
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

It does in fact pull internal MoltenVK headers for some reason: https://github.com/qt/qtbase/blob/dev/src/plugins/platforms/cocoa/qcocoawindow.h#L19

libGL shouldn't be conditional, I think.
