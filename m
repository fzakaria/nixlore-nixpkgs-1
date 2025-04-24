From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pygame{,-ce}: unbreak on darwin
Date: Thu, 24 Apr 2025 05:33:57 +0000
Message-ID: <401206.rc2057579235@nixpkgs.nixlore.dev>
In-Reply-To: <401206.patch.a6cbffdc00fe@nixpkgs.nixlore.dev>
References: <401206@nixpkgs.nixlore.dev> <401206.patch.a6cbffdc00fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401206#discussion_r2057579235
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_classic_mixer_2_0/package.nix b/pkgs/by-name/sd/SDL2_classic_mixer_2_0/package.nix
> @@ -0,0 +1,8 @@
> +{
> +  SDL2_mixer_2_0,
> +  SDL2_classic_mixer,
> +}:
> +
> +SDL2_mixer_2_0.override {
> +  SDL2_mixer = SDL2_classic_mixer;
> +}

is `SDL2_mixer_2_0` actually needed? The analogous `SDL_image_2_0` was unnecessary, see https://github.com/NixOS/nixpkgs/pull/400338/commits/8375464933954bcf54e05f979a3d2aeca0bd2632
