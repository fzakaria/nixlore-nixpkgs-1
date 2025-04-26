From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: fix configure warnings
Date: Sat, 26 Apr 2025 16:17:19 +0000
Message-ID: <402066.rc2061447923@nixpkgs.nixlore.dev>
In-Reply-To: <402066.patch.a5e6bd6c14d4@nixpkgs.nixlore.dev>
References: <402066@nixpkgs.nixlore.dev> <402066.patch.a5e6bd6c14d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402066#discussion_r2061447923
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_mixer/package.nix b/pkgs/by-name/sd/SDL2_mixer/package.nix
> @@ -38,11 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    AudioToolbox
> -    AudioUnit
> -    CoreServices
> -  ];
> +  buildInputs =
> +    [
> +      wavpack
> +      libxmp

`libxmp` does not have a maintainer listed in nixpkgs. SDL2_mixer would be the biggest dependent for it.
How much do you expect libxmp things to break, and might it make sense to adopt it if it now takes some load?

Upstream maintenance seems slow but acceptable. Your PR is fixing actual issues. I will certainly *not* block this over lack of maintenance. But might be relevant to consider.

Seeing as SDL2_mixer doesn't have a maintainer either, it probably doesn't matter anyways...
