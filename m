From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 01 Nov 2023 08:08:43 +0000
Message-ID: <264621.rc1378500900@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1378500318@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1378500318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1378500900
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -482,6 +485,9 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withVorbis "libvorbis")
>      (enableFeature withVmaf "libvmaf")
>      (enableFeature withVpx "libvpx")
> +    # (enableFeature withVpl "libvpl")
> +    # temporary use of optionals to avoid big rebuild
> +    ] ++ optionals withVpl [ (enableFeature withVpl "libvpl") ] ++ [

And then you'd simply remove 488, 489 and 491 on staging.
