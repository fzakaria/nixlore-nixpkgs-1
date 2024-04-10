From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: init at 7.2.5
Date: Wed, 10 Apr 2024 23:43:09 +0000
Message-ID: <302935.rc1560172734@nixpkgs.nixlore.dev>
In-Reply-To: <302935.patch.24d05b48033c@nixpkgs.nixlore.dev>
References: <302935@nixpkgs.nixlore.dev> <302935.patch.24d05b48033c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302935#discussion_r1560172734
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  patches = [] ++ lib.optionals useSystemJemalloc [./use_system_jemalloc.patch];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ lua ]
> +    ++ lib.optional useSystemJemalloc jemalloc
> +    ++ lib.optional withSystemd systemd
> +    ++ lib.optionals tlsSupport [ openssl ];

It would make more sense to just use `lib.optional` here to keep it consistent with the other conditionals.
