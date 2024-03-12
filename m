From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Tue, 12 Mar 2024 16:24:22 +0000
Message-ID: <295344.rc1521774923@nixpkgs.nixlore.dev>
In-Reply-To: <295344.patch.5857c130fcc6@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev> <295344.patch.5857c130fcc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#discussion_r1521774923
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -82,13 +90,13 @@
> [...]
>  , withSsh ? withHeadlessDeps # SFTP protocol
>  , withSvg ? withFullDeps # SVG protocol
> -, withSvtav1 ? withHeadlessDeps && !stdenv.isAarch64 # AV1 encoder/decoder (focused on speed and correctness)
> +, withSvtav1 ? withHeadlessDeps && !stdenv.isAarch64 && !stdenv.hostPlatform.isMinGW # AV1 encoder/decoder (focused on speed and correctness)
>  , withTensorflow ? false # Tensorflow dnn backend support
>  , withTheora ? withHeadlessDeps # Theora encoder
> -, withV4l2 ? withHeadlessDeps && !stdenv.isDarwin # Video 4 Linux support
> +, withV4l2 ? withHeadlessDeps && !stdenv.isDarwin && !stdenv.hostPlatform.isMinGW # Video 4 Linux support

```suggestion
, withV4l2 ? withHeadlessDeps && stdenv.isLinux # Video 4 Linux support
```
