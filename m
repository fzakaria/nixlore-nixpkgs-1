From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] got: 0.106 -> 0.108, format, use nix-update-script, fix darwin build
Date: Sat, 25 Jan 2025 21:17:49 +0000
Message-ID: <360965.rc1929611072@nixpkgs.nixlore.dev>
In-Reply-To: <360965.patch.fdbbb617af0b@nixpkgs.nixlore.dev>
References: <360965@nixpkgs.nixlore.dev> <360965.patch.fdbbb617af0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360965#discussion_r1929611072
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -1,44 +1,51 @@
> [...]
> +    libressl
> +    libbsd
> +    libevent
> +    libuuid
> +    libmd
> +    zlib
> +    ncurses
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libossp_uuid apple-sdk_15 ];

Is this invariant under nixfmt?
