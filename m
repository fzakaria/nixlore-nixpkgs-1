From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: some clean up of nvidia stuff and some general improvements
Date: Mon, 25 Mar 2024 22:41:41 +0000
Message-ID: <299009.rc1538326235@nixpkgs.nixlore.dev>
In-Reply-To: <299009.patch.984c056f8622@nixpkgs.nixlore.dev>
References: <299009@nixpkgs.nixlore.dev> <299009.patch.984c056f8622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299009#discussion_r1538326235
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -91,7 +93,7 @@
>  , withSsh ? withHeadlessDeps # SFTP protocol
>  , withSvg ? withFullDeps # SVG protocol
>  , withSvtav1 ? withHeadlessDeps && !stdenv.isAarch64 && !stdenv.hostPlatform.isMinGW # AV1 encoder/decoder (focused on speed and correctness)
> -, withTensorflow ? false # Tensorflow dnn backend support
> +, withTensorflow ? false # Tensorflow dnn backend support # Increases closure size by ~390 MiB

```suggestion
, withTensorflow ? false # Tensorflow dnn backend support (increases closure size by ~390 MiB)
```
I think this is better.
