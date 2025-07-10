From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] game-music-emu: 0.6.3 -> 0.6.4 | source migration
Date: Thu, 10 Jul 2025 13:35:42 +0000
Message-ID: <415836.rc2197756408@nixpkgs.nixlore.dev>
In-Reply-To: <415836.rc2197669251@nixpkgs.nixlore.dev>
References: <415836@nixpkgs.nixlore.dev> <415836.rc2197669251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415836#discussion_r2197756408
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
> @@ -1,21 +1,22 @@
> [...]
> -  src = fetchurl {
> -    url = "https://bitbucket.org/mpyne/game-music-emu/downloads/${pname}-${version}.tar.xz";
> -    sha256 = "07857vdkak306d9s5g6fhmjyxk7vijzjhkmqb15s7ihfxx9lx8xb";
> +  src = fetchFromGitHub {
> +    owner = "libgme";
> +    repo = "game-music-emu";
> +    tag = version;
> +    hash = "sha256-XmPcFfKsEe07hH7f0xMs9hRJshOO/p58Zm9fYsmCCoA=";

Possible build failure is musl specific — I didn't do any further investigation once I discovered the broken hash.
