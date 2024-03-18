From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Mon, 18 Mar 2024 19:01:23 +0000
Message-ID: <296950.rc1529097004@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1528960779@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1528960779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1529097004
X-GitHub-Login: kintrix007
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

Indeed, it does not build without explicitly adding `autoconf-archive`.
