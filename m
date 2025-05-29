From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 29 May 2025 22:00:51 +0000
Message-ID: <398813.rc2114814972@nixpkgs.nixlore.dev>
In-Reply-To: <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2114814972
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    pkg-config
> +    copyDesktopItems
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    rust-jemalloc-sys-unprefixed
> +    sqlite

I think you need to add `env.LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";`, otherwise this has no effect.
