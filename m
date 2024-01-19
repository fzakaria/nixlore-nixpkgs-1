From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Fri, 19 Jan 2024 08:59:41 +0000
Message-ID: <281605.rc1458609327@nixpkgs.nixlore.dev>
In-Reply-To: <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1458609327
X-GitHub-Login: Atemu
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

Have you verified that these work?
