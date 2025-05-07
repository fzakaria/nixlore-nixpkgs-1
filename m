From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysdl2: exclude failing tests
Date: Wed, 07 May 2025 22:05:23 +0000
Message-ID: <404988.rc2078556795@nixpkgs.nixlore.dev>
In-Reply-To: <404988.patch.51a9830754c5@nixpkgs.nixlore.dev>
References: <404988@nixpkgs.nixlore.dev> <404988.patch.51a9830754c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404988#discussion_r2078556795
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -82,29 +82,9 @@ buildPythonPackage rec {
> [...]
> -    "test_from_text"
> -
> -    "test_SDL_Init"
> -    "test_SDL_InitSubSystem"
> -    "test_SDL_SetWindowIcon"
> +    # TODO: Remove once sdl2-compat is updated to 2.32.56
> +    "test_SDL_SetWindowDisplayMode"
> +    "test_SDL_SetWindowFullscreen"

Also appear to need to disable `test_SDL_GetPlatform` on darwin as it doesn't like modern macos reporting itself as `macOS`.
