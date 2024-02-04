From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nudoku: 2.1.0 -> 5.0.0
Date: Sun, 04 Feb 2024 23:46:53 +0000
Message-ID: <286390.rc1477504519@nixpkgs.nixlore.dev>
In-Reply-To: <286390@nixpkgs.nixlore.dev>
References: <286390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286390#discussion_r1477504519
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
> @@ -1,41 +1,25 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace configure.ac --replace 0.19 0.20
> -  '';
> -
>    nativeBuildInputs = [ autoreconfHook pkg-config gettext ];
>    buildInputs = [ ncurses ];
>  
> -  configureFlags = lib.optional stdenv.hostPlatform.isMusl "--disable-nls";

The release note says that musl build is fixed, however I don't know if this is still required
