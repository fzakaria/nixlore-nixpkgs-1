From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Wed, 25 Jun 2025 05:33:03 +0000
Message-ID: <419673.rc2165820137@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#discussion_r2165820137
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spot-tools/package.nix b/pkgs/by-name/sp/spot-tools/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "2.13.2";
> +
> +  src = fetchurl {
> +    url = "https://www.lrde.epita.fr/dload/spot/spot-${version}.tar.gz";
> +    hash = "sha256-pBKzu675UCFaL3GHDuJPAdciM4tlfK2YOfOaz/GEEBE=";
> +  };
> +
> +  buildInputs = [ python3 ];

~~And i don't understand the purpose of Python. Is it supposed to have libraries/headers to link against? or to be executed? If the latter, it belongs to `nativeBuildInputs`.~~ It's indeed used purely for the sake of its headers, ignore the text above 😅 

Also, at least `python/Makefile.in` seems to run Perl, are you sure it's not needed in `nativeBuildInputs` as well?
