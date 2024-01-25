From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Thu, 25 Jan 2024 04:25:58 +0000
Message-ID: <283592.rc1465826135@nixpkgs.nixlore.dev>
In-Reply-To: <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1465826135
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -27,11 +43,24 @@ stdenv.mkDerivation rec {
>    configureFlags = lib.optional enableSdl2 "--enable-sdl2";
>  
>    installFlags = [ "bindir=$(out)/bin" ];
> +}
> +else stdenv.mkDerivation {

I don't think you need two `mkDerivation`s for darwin support to happen, especially if everything is built from source. Try using

- `buildInputs = lib.optionals stdenv.isLinux [ ... ] ++ lib.optionals stdenv.isDarwin [ ... ]`
- `buildPhase = if stdenv.isDarwin then "something" else null`
- `makefile = if stdenv.isDarwin then "Makefile.osx" else "Makefile"`

to fit the logic into one.
