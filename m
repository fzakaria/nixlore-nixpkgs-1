From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 08:05:58 +0000
Message-ID: <288072.rc1533396349@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1533396349
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,14 +49,26 @@ stdenv.mkDerivation rec {
> [...]
> +    owner = "86Box";
> +    repo = "roms";
> +    rev = "v${version}";
> +    hash = "sha256-1HtoizO0QIGNjQTW0clzRp40h1ulw55+iTYz12UJSms=";
> +  });
> +
> +  postInstall = ''
> +    if [ ! -z "$roms" ]; then

This is terrible. Why not using Nix to perform such a check? How about using a `let in` predicate in the beginning of the expression, and set `roms` there unconditionally, and then in the `postInstall`, use `lib.optionalString unfreeEnableRoms`?
