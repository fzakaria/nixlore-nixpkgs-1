From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 05 Dec 2023 18:27:23 +0000
Message-ID: <264621.rc1416116333@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1415391508@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1415391508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1416116333
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -482,6 +485,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withVorbis "libvorbis")
>      (enableFeature withVmaf "libvmaf")
>      (enableFeature withVpx "libvpx")
> +  ] ++ optionals withVpl [
> +    # temporary use of optionals to avoid big rebuild
> +    (enableFeature withVpl "libvpl")
> +  ] ++ [

it was introduced in [this commit](https://github.com/FFmpeg/FFmpeg/commit/7158f1e64d9b76afea78537a35c465447df0cff8) and these tags contain it:

- [n6.2-dev](https://github.com/FFmpeg/FFmpeg/releases/tag/n6.2-dev)
- [n6.1](https://github.com/FFmpeg/FFmpeg/releases/tag/n6.1)
- [n6.1-dev](https://github.com/FFmpeg/FFmpeg/releases/tag/n6.1-dev)
- [n6.0.1](https://github.com/FFmpeg/FFmpeg/releases/tag/n6.0.1)
- [n6.0](https://github.com/FFmpeg/FFmpeg/releases/tag/n6.0)

So I assume that means version 6 was the first
