From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 18 May 2025 20:51:58 +0000
Message-ID: <404027.rc2094623570@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2094104412@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2094104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2094623570
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,130 @@
> [...]
> +    perl
> +    pgWithExtensions
> +    python3
> +    python3Packages.build
> +    readline
> +    sqlite
> +    zlib
> +  ];

Omnigres build system does work on macOS – every day. I am not sure where did the `libcap` requirement came through here. We don't require it.

Boost and sqlite are vendored, so can be safely removed indeed.

libuv is explicitly not used at this time, so it can be removed.

I suspect bzip2 bled through the vendored pcre2 dependency, where it is optional. I don't think we are using it in any way.

Brotli was intended to be a static dependency brought it but we may have missed it. It's optional but would enable HTTP response compression.
