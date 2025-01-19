From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbzip2: fix clang-19 build
Date: Sun, 19 Jan 2025 15:28:05 +0000
Message-ID: <371515.rc1921579044@nixpkgs.nixlore.dev>
In-Reply-To: <371515.rc1921576444@nixpkgs.nixlore.dev>
References: <371515@nixpkgs.nixlore.dev> <371515.rc1921576444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371515#discussion_r1921579044
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbzip2/package.nix b/pkgs/by-name/pb/pbzip2/package.nix
> @@ -18,13 +19,29 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-/twP8HyHP4cAVgb5cUPq0CgDxUgDYPdd9haH9wDOrz8=";
> +    })
> +  ];
>  
> -  preBuild = "substituteInPlace Makefile --replace g++ c++";
> +  postPatch = ''
> +    substituteInPlace pbzip2.cpp \
> +      --replace-fail '"PRIuMAX"' '" PRIuMAX "'

full error:
```
 > pbzip2.cpp:2075:39: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
       >  2075 |                 fprintf(stderr, "    Output Size: %"PRIuMAX" bytes\n", (uintmax_t)CompressedSize);
       >       |                                                     ^
       >       | 
```
