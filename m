From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] {SDL2_classic, sdl2-compat}: add passthru.sdlLibs
Date: Wed, 14 May 2025 21:45:45 +0000
Message-ID: <407174.rc2089800412@nixpkgs.nixlore.dev>
In-Reply-To: <407174.rc2089797996@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev> <407174.rc2089797996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174#discussion_r2089800412
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_classic_image/package.nix b/pkgs/by-name/sd/SDL2_classic_image/package.nix
> @@ -1,13 +1,5 @@
> [...]
> -(SDL2_image.override {
> -  SDL2 = SDL2_classic;
> -  inherit enableSTB;
> -}).overrideAttrs
> -  {
> -    pname = "SDL2_classic_image";
> -  }
> +if enableSTB == null then SDL2_classic.sdlLibs.SDL2_image else SDL2_classic.sdlLibs.SDL2_image.override { }

Oops, missed that, good catch!
