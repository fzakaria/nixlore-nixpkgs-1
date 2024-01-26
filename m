From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: fix UTF-8 encoding issue for JVM dependencies
Date: Fri, 26 Jan 2024 12:33:56 +0000
Message-ID: <283973.rc1467603126@nixpkgs.nixlore.dev>
In-Reply-To: <283973.rc1467550156@nixpkgs.nixlore.dev>
References: <283973@nixpkgs.nixlore.dev> <283973.rc1467550156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283973#discussion_r1467603126
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -16,14 +16,13 @@
> [...]
> -    "-J-Dsun.stderr.encoding=UTF-8"
>    ]
>    # Extra arguments to be passed to the native-image
>  , extraNativeImageBuildArgs ? [ ]
>    # XMX size of GraalVM during build
>  , graalvmXmx ? "-J-Xmx6g"
>  , meta ? { }
> +, LC_ALL ? "en_US.UTF-8"

> yes, this is on x86_64-linux

So the weird issue with `C.UTF-8` that I remember is basically that, it works in Linux and doesn't work in Darwin.

I much prefer to be sane here and default to `en_US.UTF-8` so at least this is consistent between different platforms. Anyone that needs `C.UTF-8` in Linux can override.
