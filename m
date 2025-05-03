From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 15:30:53 +0000
Message-ID: <403871.rc2072415754@nixpkgs.nixlore.dev>
In-Reply-To: <403871.rc2072408822@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.rc2072408822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072415754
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

oh okay I was unaware of the caching side of things, yeah then it doesn't make sense, this was the only thing I was unsure of, the rest of the PR looks good to me though
