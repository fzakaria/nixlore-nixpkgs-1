From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 18:31:20 +0000
Message-ID: <405305.rc2080255869@nixpkgs.nixlore.dev>
In-Reply-To: <405305.patch.69948e3608e3@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev> <405305.patch.69948e3608e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#discussion_r2080255869
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -66,24 +97,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
> +    inherit
> +      SDL_image
> +      SDL_ttf
> +      SDL_mixer
> +      SDL_sound
> +      tennix

why tennix specifically? I'd much prefer having `dosbox` here, dosbox -> bottles actually goes into a popular piece of software.
