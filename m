From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrlicht: 1.8.4 -> 1.8.5
Date: Mon, 08 Jul 2024 19:16:41 +0000
Message-ID: <321139.rc1669159143@nixpkgs.nixlore.dev>
In-Reply-To: <321139.patch.49dd50f00466@nixpkgs.nixlore.dev>
References: <321139@nixpkgs.nixlore.dev> <321139.patch.49dd50f00466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321139#discussion_r1669159143
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
> @@ -39,5 +39,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.zlib;
>      description = "Open source high performance realtime 3D engine written in C++";
>      platforms = lib.platforms.darwin;
> +    broken = lib.platforms.darwin;

```suggestion
    broken = stdenv.isDarwin;
```

or 

```suggestion
    badPlatforms = lib.platforms.darwin;
```
