From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] game-music-emu: 0.6.3 -> 0.6.4 | source migration
Date: Thu, 10 Jul 2025 14:47:39 +0000
Message-ID: <415836.rc2197955981@nixpkgs.nixlore.dev>
In-Reply-To: <415836.rc2197669251@nixpkgs.nixlore.dev>
References: <415836@nixpkgs.nixlore.dev> <415836.rc2197669251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415836#discussion_r2197955981
X-GitHub-Login: bloominstrong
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

>To me, this looks like something in the fetcher might have changed and be broken (?).

Maybe something to do with [Treewide rev > tag](https://github.com/NixOS/nixpkgs/pull/418147)

Looks like I was wrong about the UBSAN defaulting it to off was added and then removed between 0.6.3 and 0.6.4 with [added](https://github.com/libgme/game-music-emu/commit/f0825e4e0d00e11ac6982da41b424f0865cd53b6) and [removed](https://github.com/libgme/game-music-emu/pull/92) . so the cmake flag will need to be added back as well (sorry for the messy PR).
`cmakeFlags = [ "-DENABLE_UBSAN=OFF" ];`
