From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenJDK/OpenJFX updates
Date: Thu, 24 Oct 2024 21:32:46 +0000
Message-ID: <351025.rc1815717689@nixpkgs.nixlore.dev>
In-Reply-To: <351025.patch.f95c2f68da04@nixpkgs.nixlore.dev>
References: <351025@nixpkgs.nixlore.dev> <351025.patch.f95c2f68da04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351025#discussion_r1815717689
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
> @@ -69,25 +69,17 @@ stdenv.mkDerivation {
> [...]
> -        (fetchpatch2 {
> -          url = "https://github.com/openjdk/jfx23u/commit/aba60fda1c82f00e8e685107592305c403a31287.patch?full_index=1";
> -          hash = "sha256-+aRhTwi4VQthAq1SH1jxPl0mTosNMKoTY52jm+jiKso=";
> -        })
> -      ]
> -    else if atLeast21 then
> +  patches = lib.optionals (!atLeast23) (
> +    if atLeast21 then

Nitpick, but I think this double version check with an inversion makes the code kinda difficult to understand.
