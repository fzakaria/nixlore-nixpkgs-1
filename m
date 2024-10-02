From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] SDL2: 2.30.6 -> 2.30.9
Date: Wed, 02 Oct 2024 01:43:53 +0000
Message-ID: <340077.rc1783746707@nixpkgs.nixlore.dev>
In-Reply-To: <340077.rc1752240834@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev> <340077.rc1752240834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077#discussion_r1783746707
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
> @@ -166,29 +166,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> +  postInstall =
> +    (if withStatic then
> +      ''rm $out/lib/*.la''
> +     else
> +       ''rm $out/lib/*.a'')
> +    + "\n" +
> +    ''moveToOutput bin/sdl2-config "$dev"'';

Formatter undid this.
