From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libewf-legacy: init at 20140814
Date: Tue, 09 Jan 2024 20:43:37 +0000
Message-ID: <278342.rc1446594648@nixpkgs.nixlore.dev>
In-Reply-To: <278342.rc1445985247@nixpkgs.nixlore.dev>
References: <278342@nixpkgs.nixlore.dev> <278342.rc1445985247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278342#discussion_r1446594648
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libewf-legacy/default.nix b/pkgs/development/libraries/libewf-legacy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/libyal/libewf-legacy/releases/download/${version}/libewf-${version}.tar.gz";
> +    hash = "sha256-OM3QXwnaIDeo66UNjzmu6to53SxgCMn/rE9VTPlX5BQ=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ zlib openssl libuuid ]
> +    ++ lib.optionals stdenv.isDarwin [ bzip2 ];

I followed the same "style" of [libewf](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libewf/default.nix) file. libewf-legacy is an old version of libewf but it is needed since a lot of applications work with old versions of libewf. For this reason, libewf developers decided to create this "legacy" fork that is still maintained.
