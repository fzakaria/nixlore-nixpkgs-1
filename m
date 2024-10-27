From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Sun, 27 Oct 2024 15:15:55 +0000
Message-ID: <337010.rc1818121992@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1818121992
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    cd build/linux
> +    export AS=nasm
> +  '';
> +
> +  configureFlags = [
> +    (lib.enableFeature (!stdenv.hostPlatform.isStatic) "shared")
> +    "--system-libxavs2"
> +  ];

```suggestion
  configureFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [
    (lib.enableFeature true "shared")
    "--system-libxavs2"
  ];
```
