From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyplot: 1.5.2 -> 1.6.1
Date: Fri, 12 Jan 2024 22:44:28 +0000
Message-ID: <280602.rc1450990556@nixpkgs.nixlore.dev>
In-Reply-To: <280602.rc1450989908@nixpkgs.nixlore.dev>
References: <280602@nixpkgs.nixlore.dev> <280602.rc1450989908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280602#discussion_r1450990556
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttyplot/default.nix b/pkgs/tools/misc/ttyplot/default.nix
> @@ -1,21 +1,20 @@
> [...]
> -
> -  buildPhase = ''
> -   ${stdenv.cc}/bin/cc ./ttyplot.c -lncurses -o ttyplot
> -  '';
> +  buildInputs = [
> +    pkg-config
> +    ncurses
> +  ];

@Lassulus PS: `licenses.unlicense;` does not look like Apache 2. Is that intentional?
