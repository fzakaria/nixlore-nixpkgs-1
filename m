From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Sat, 30 Aug 2025 06:25:14 +0000
Message-ID: <401257.rc2311812675@nixpkgs.nixlore.dev>
In-Reply-To: <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev> <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#discussion_r2311812675
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -1,5 +1,201 @@
> [...]
> +
> +let
>    version = "1.3.8";
>    rev = "release-${version}";
>    sha256 = "1pw4ndwn9rr1cxw5qiw32r9la2z9zbjphgsqq1hj2yy4blwv419r";
> +  onOff = value: if value then "ON" else "OFF";
> +in
> +stdenv.mkDerivation {

Maybe use `finalAttrs` in place of `let in`? also:
- rev -> tag
- sha256 -> hash
