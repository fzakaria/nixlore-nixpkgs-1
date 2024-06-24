From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stepmania: fix `aarch64-linux` build by using libpng from nixpkgs
Date: Mon, 24 Jun 2024 17:38:22 +0000
Message-ID: <285946.rc1651394947@nixpkgs.nixlore.dev>
In-Reply-To: <285946.rc1476933741@nixpkgs.nixlore.dev>
References: <285946@nixpkgs.nixlore.dev> <285946.rc1476933741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285946#discussion_r1651394947
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stepmania/default.nix b/pkgs/games/stepmania/default.nix
> @@ -11,6 +11,7 @@
>  , gtk2
>  , libmad
>  , libogg
> +, libpng

It seems to be through ffmpeg

```
$ nix why-depends .#stepmania .#libpng.out
/nix/store/hdzqdvifvw6v94f2y5v9l03wmmai01bg-stepmania-5.1.0-b2-unstable-2022-11-14
└───/nix/store/fj85yvx8zmakhf63xj0jkrnsih057514-ffmpeg-6.1.1-lib
    └───/nix/store/jlf6951b8ir7zisvypy26xn43jdsv9vk-fontconfig-2.15.0-lib
        └───/nix/store/h6v38d224rxbwbfj95wi3cq3gnmb9fr5-libpng-apng-1.6.43
```
