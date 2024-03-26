From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: some clean up of nvidia stuff and some general improvements
Date: Tue, 26 Mar 2024 19:48:14 +0000
Message-ID: <299009.rc1540003439@nixpkgs.nixlore.dev>
In-Reply-To: <299009.rc1538326235@nixpkgs.nixlore.dev>
References: <299009@nixpkgs.nixlore.dev> <299009.rc1538326235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299009#discussion_r1540003439
X-GitHub-Login: jopejoe1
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

does indeed looks better
