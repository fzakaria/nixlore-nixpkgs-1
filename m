From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libewf-legacy: init at 20140814
Date: Sun, 21 Jan 2024 10:40:38 +0000
Message-ID: <278342.rc1460802657@nixpkgs.nixlore.dev>
In-Reply-To: <278342.rc1445985247@nixpkgs.nixlore.dev>
References: <278342@nixpkgs.nixlore.dev> <278342.rc1445985247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278342#discussion_r1460802657
X-GitHub-Login: 7c6f434c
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

https://github.com/NixOS/nixpkgs/pull/145552 — this is below my level of caring for Darwin, it fixes the build on a platform I avoid, not too horrible, good enough for me. I guess enabling this unconditionally wouldn't break things anyway.
