From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: some more improvements
Date: Fri, 08 Mar 2024 11:01:54 +0000
Message-ID: <292498.rc1517573225@nixpkgs.nixlore.dev>
In-Reply-To: <292498.r1924630274@nixpkgs.nixlore.dev>
References: <292498@nixpkgs.nixlore.dev> <292498.r1924630274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292498#discussion_r1517573225
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -27,20 +27,26 @@
> [...]
> +, withCuda ? withFullDeps && withFfnvcodec
>  , withCudaLLVM ? withFullDeps
> +, withCuvid ? withHeadlessDeps && withFfnvcodec
>  , withDav1d ? withHeadlessDeps # AV1 decoder (focused on speed and correctness)
>  , withDc1394 ? withFullDeps && !stdenv.isDarwin # IIDC-1394 grabbing (ieee 1394)
>  , withDrm ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD) # libdrm support
>  , withFdkAac ? withFullDeps && (!withGPL || withUnfree) # Fraunhofer FDK AAC de/encoder
> +, withFfnvcodec ? withHeadlessDeps && (with stdenv; !isDarwin && !isAarch32 && !hostPlatform.isRiscV && hostPlatform == buildPlatform) # dynamically linked Nvidia code

```suggestion
, withNvcodec ? withHeadlessDeps && (with stdenv; !isDarwin && !isAarch32 && !hostPlatform.isRiscV && hostPlatform == buildPlatform) # dynamically linked Nvidia code
```
