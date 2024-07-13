From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ukmm: 0.11.1 -> 0.12.1
Date: Sat, 13 Jul 2024 21:46:52 +0000
Message-ID: <325139.rc1676954757@nixpkgs.nixlore.dev>
In-Reply-To: <325139.rc1676880467@nixpkgs.nixlore.dev>
References: <325139@nixpkgs.nixlore.dev> <325139.rc1676880467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325139#discussion_r1676954757
X-GitHub-Login: kira-bruneau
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

This took me a little bit longer than I expected, apparently `NIX_LDFLAGS` doesn't change any of the rust link flags. I noticed that the wrapper executable linked to the libraries from `NIX_LDFLAGS` but not `.ukmm-wrapped`... so I copied over a pattern I saw other packages were using with `RUSTFLAGS`.

It should be good now! Thanks for the review! :blush:
