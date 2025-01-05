From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: init vanillatd and vanillara
Date: Sun, 05 Jan 2025 13:20:18 +0000
Message-ID: <370873.rc1903270093@nixpkgs.nixlore.dev>
In-Reply-To: <370873.rc1903267198@nixpkgs.nixlore.dev>
References: <370873@nixpkgs.nixlore.dev> <370873.rc1903267198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370873#discussion_r1903270093
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -0,0 +1,264 @@
> [...]
> +  ];
> +
> +  # TODO: Fix this from the upstream
> +  # remove the old FindSDL2.cmake logic, use cmake's built-in SDL2 support
> +  # replace ${SDL2_LIBRARY} to SDL2::SDL2 in CMakeLists.txt
> +  preConfigure = ''
> +    rm cmake/FindSDL2.cmake
> +    sed -i 's/..SDL2_LIBRARY./SDL2::SDL2/g' CMakeLists.txt

I tried but it not works here.
```nix
  preConfigure = ''
    rm cmake/FindSDL2.cmake

    substituteInPlace CMakeLists.txt --replace-fail '$\{SDL2_LIBRARY}' "SDL2::SDL2"
  '';
```

```
substituteStream() in derivation vanillatd-0.0.0: ERROR: pattern \$\\\{SDL2_LIBRARY\} doesn't match anything in file 'CMakeLists.txt'
```

Only this works

```
substituteInPlace CMakeLists.txt --replace-fail '${"$" + "{SDL2_LIBRARY}"}' "SDL2::SDL2"
```
