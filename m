From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ukmm: 0.11.1 -> 0.12.1
Date: Sat, 13 Jul 2024 18:50:10 +0000
Message-ID: <325139.rc1676880467@nixpkgs.nixlore.dev>
In-Reply-To: <325139.patch.f88960c7b6a1@nixpkgs.nixlore.dev>
References: <325139@nixpkgs.nixlore.dev> <325139.patch.f88960c7b6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325139#discussion_r1676880467
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ukmm/default.nix b/pkgs/tools/games/ukmm/default.nix
> @@ -36,7 +37,12 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    preFixup = ''
> -    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]})
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${

LD_LIBRARY_PATH leaks into child processes (ie firefox if you click on a link). this can have undesirable effects. Can you instead:
- force-link the libs with NIX_LDFLAGS ?
- add them to the rpath with patchelf ?
