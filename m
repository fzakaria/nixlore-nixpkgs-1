From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Sat, 20 Jan 2024 10:23:50 +0000
Message-ID: <281605.rc1460352783@nixpkgs.nixlore.dev>
In-Reply-To: <281605.rc1458609327@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.rc1458609327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1460352783
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -376,14 +382,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>       */
> -    # On some ARM platforms --enable-thumb
> -    "--enable-shared"
> -    "--enable-pic"
> +    (enableFeature withStatic "static")
> +    (enableFeature withShared "shared")
> +    (enableFeature withPic "pic")
> +    (enableFeature withThumb "thumb")

Tested static and shared (works if one or both are enabled, static only tested on headless), chaining pic works with static, on shared it needs to be enabled otherwise, the build fails. I cannot test enabling thumb as I do not own a 32-bit arm machine with thumb support
