From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 15:27:04 +0000
Message-ID: <403871.rc2072415116@nixpkgs.nixlore.dev>
In-Reply-To: <403871.rc2072408822@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.rc2072408822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072415116
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
> @@ -62,9 +62,14 @@ stdenv.mkDerivation {
> [...]
> -    ln -sv ${soundtrack_src} $out/share/games/openclonk/Music.ocg
> -  '';
> +  postInstall =
> +    ''
> +      mv $out/games/openclonk $out/bin
> +      rm -r $out/games
> +    ''
> +    + lib.optionalString enableSoundtrack ''

I don't see the upside to it. The package would not be cached, which is at least the case right now when not enabling the soundtrack. It would maybe be nice to make the toggle produce a wrapped openclonk including the soundtrack - but re-using the free version underneath. That would be much better caching.
