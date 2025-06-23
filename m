From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix cross compilation
Date: Mon, 23 Jun 2025 08:15:11 +0000
Message-ID: <418646.rc2160996667@nixpkgs.nixlore.dev>
In-Reply-To: <418646.patch.3a21e9629f4c@nixpkgs.nixlore.dev>
References: <418646@nixpkgs.nixlore.dev> <418646.patch.3a21e9629f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418646#discussion_r2160996667
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -65,15 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ++ lib.optionals testSupport [
> -      "installedTests"
> -    ];
> +  outputs = [
> +    "lib"
> +    "dev"
> +    "out"
> +    "installedTests"

this output should probably be conditional on `finalAttrs.finalPackage.doCheck`, or it'll fail if it is empty, no?
