From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Wed, 22 May 2024 21:14:10 +0000
Message-ID: <309064.rc1610656940@nixpkgs.nixlore.dev>
In-Reply-To: <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.patch.9b1c6681273b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1610656940
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -57,26 +63,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      qtsvg
>      qtwayland
>      wayland
> -  ]
> -  ++ cubeb.passthru.backendLibs;
> +  ] ++ cubeb.passthru.backendLibs;
> +
> +  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTS" true) ];

This attribute also switched places, and you removed the line break and indentation, with no justification.
