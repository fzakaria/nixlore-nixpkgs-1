From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Mon, 18 Mar 2024 17:17:26 +0000
Message-ID: <296950.rc1528962083@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1528960779@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1528960779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1528962083
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    boost
> +  ];
> +
> +  buildPhase = ''
> +    autoreconf -i
> +    ./configure --prefix=$out
> +    make
> +  '';

You should also remove most `autoconf`-related packages from `nativeBuildInputs` when replacing them by `autoreconfHook` (I think `autoconf-archive` needs to stay though).
