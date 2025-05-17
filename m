From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gfx: mark broken on darwin
Date: Sat, 17 May 2025 15:41:37 +0000
Message-ID: <404949.rc2094151997@nixpkgs.nixlore.dev>
In-Reply-To: <404949.patch.622a91027a5c@nixpkgs.nixlore.dev>
References: <404949@nixpkgs.nixlore.dev> <404949.patch.622a91027a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404949#discussion_r2094151997
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_gfx/package.nix b/pkgs/by-name/sd/SDL_gfx/package.nix
> @@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.zlib;
>      teams = [ lib.teams.sdl ];
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    badPlatforms = lib.platforms.darwin;
```
iirc marking badPlatforms gives nicer error output than broken, as broken has no way to report on which platforms it is actually broken
