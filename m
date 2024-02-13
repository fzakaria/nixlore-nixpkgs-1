From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] megapixels: 1.7.0 -> 1.8.0
Date: Tue, 13 Feb 2024 10:19:23 +0000
Message-ID: <288292.rc1487554527@nixpkgs.nixlore.dev>
In-Reply-To: <288292.rc1486698456@nixpkgs.nixlore.dev>
References: <288292@nixpkgs.nixlore.dev> <288292.rc1486698456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288292#discussion_r1487554527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
> @@ -27,15 +27,15 @@ let
>      ++ optionals jpgSupport [ graphicsmagick exiftool ]
>    );
>  in
> -stdenv.mkDerivation rec {
> -  pname = "megapixels";
> -  version = "1.7.0";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "Megapixels";

> What I'm missing though is an explanation of _why_ this is important. Any ideas?

It makes it easier to guess it and it is more uniform. Also some projects are not very consistent. 

> There are also many packages that don't follow this rule, for example the R package or SDL.

Those should really be renamed but for packages like SDL that is usually a bigger undertaking.

> What are your opinions on that change?

Not sure if there are explicit rules about that but generally pname should be equal to attr unless eg we have a wrapper or some other good reason.
