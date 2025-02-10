From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: unconditionally enable Vulkan and libGL support
Date: Mon, 10 Feb 2025 19:58:57 +0000
Message-ID: <380739.rc1949797585@nixpkgs.nixlore.dev>
In-Reply-To: <380739.patch.2339b13d54b5@nixpkgs.nixlore.dev>
References: <380739@nixpkgs.nixlore.dev> <380739.patch.2339b13d54b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380739#discussion_r1949797585
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
> @@ -160,20 +161,14 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional (cups != null && lib.meta.availableOn stdenv.hostPlatform cups) cups;
>  
>    buildInputs =
>      lib.optionals (lib.meta.availableOn stdenv.hostPlatform at-spi2-core) [
>        at-spi2-core
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin darwinVersionInputs
> +    ++ lib.optional stdenv.hostPlatform.isDarwin moltenvk

Maybe combine this with the previous line?
