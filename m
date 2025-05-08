From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 18:14:43 +0000
Message-ID: <405305.rc2080218807@nixpkgs.nixlore.dev>
In-Reply-To: <405305.rc2080212230@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev> <405305.rc2080212230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#discussion_r2080218807
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -52,8 +58,32 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.optionals openglSupport [ libGLU ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'set(CMAKE_SKIP_RPATH TRUE)' 'set(CMAKE_SKIP_RPATH FALSE)'

Apparently not: https://stackoverflow.com/a/57861611

I don't really understand why it's set up like this upstream, there is no explanation for it in [the introducing commit](https://github.com/libsdl-org/sdl12-compat/commit/40572e66e13b3be3affb5e4a64a20d9f6fa67c51).
