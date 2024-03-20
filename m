From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: some more improvements
Date: Wed, 20 Mar 2024 20:21:55 +0000
Message-ID: <292498.rc1532801170@nixpkgs.nixlore.dev>
In-Reply-To: <292498.r1924630274@nixpkgs.nixlore.dev>
References: <292498@nixpkgs.nixlore.dev> <292498.r1924630274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292498#discussion_r1532801170
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -91,7 +91,7 @@
>  , withSsh ? withHeadlessDeps # SFTP protocol
>  , withSvg ? withFullDeps # SVG protocol
>  , withSvtav1 ? withHeadlessDeps && !stdenv.isAarch64 && !stdenv.hostPlatform.isMinGW # AV1 encoder/decoder (focused on speed and correctness)
> -, withTensorflow ? false # Tensorflow dnn backend support
> +, withTensorflow ? false # Tensorflow dnn backend support # Increases closure size by ~390 MiB

If it does indeed eval without allowInsecure now and "only" adds 390MiB, we could think about enabling it.

I'd like to resolve https://github.com/NixOS/nixpkgs/issues/271863 beforehand though.
