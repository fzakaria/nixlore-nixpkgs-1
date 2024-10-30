From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 18:13:39 +0000
Message-ID: <337010.rc1823161102@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.3ec64f388b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1823161102
X-GitHub-Login: FliegendeWurst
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

```suggestion
  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
    "--cross-prefix=${stdenv.hostPlatform.config}-"
  ];
```
Then, pkgsBuildBuild.binutils-unwrapped can be dropped
