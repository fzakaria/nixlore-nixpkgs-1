From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 15:06:47 +0000
Message-ID: <403871.rc2072411751@nixpkgs.nixlore.dev>
In-Reply-To: <403871.rc2072408822@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.rc2072408822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072411751
X-GitHub-Login: FKouhai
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

yeah I was referring to removing the toggle and setting the package as unfree
