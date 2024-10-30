From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 19:14:53 +0000
Message-ID: <337010.rc1823242625@nixpkgs.nixlore.dev>
In-Reply-To: <337010.rc1823161102@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.rc1823161102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1823242625
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davs2/package.nix b/pkgs/by-name/da/davs2/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cd build/linux
> +    export AS=nasm
> +  '';
> +
> +  configureFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [
> +    (lib.enableFeature true "shared")
> +    "--system-libdavs2"
> +  ];

Added `--cross-prefix=${stdenv.cc.targetPrefix}`
