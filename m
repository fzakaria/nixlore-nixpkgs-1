From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: init vanillatd and vanillara
Date: Mon, 06 Jan 2025 05:50:10 +0000
Message-ID: <370873.rc1903689468@nixpkgs.nixlore.dev>
In-Reply-To: <370873.rc1903267198@nixpkgs.nixlore.dev>
References: <370873@nixpkgs.nixlore.dev> <370873.rc1903267198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370873#discussion_r1903689468
X-GitHub-Login: DimitarNestorov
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

Try `''${SDL2_LIBRARY}`

> `$` can be escaped by prefixing it with `''` (that is, two single quotes), i.e., `''$`.

https://nix.dev/manual/nix/2.18/language/values
