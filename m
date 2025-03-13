From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Thu, 13 Mar 2025 09:03:40 +0000
Message-ID: <386495.rc1993067707@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#discussion_r1993067707
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -48,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "SDL2COMPAT_TESTS" finalAttrs.finalPackage.doCheck)
>    ];

Assuming there is no harm in setting the environment variable at the build stage, we should just do
```
env.SDL_TESTS_QUICK = 1;
```
