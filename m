From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Thu, 07 Mar 2024 14:59:14 +0000
Message-ID: <292993.rc1516296430@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1516296430
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/autotools.nix b/pkgs/servers/sql/postgresql/autotools.nix
> @@ -0,0 +1,163 @@
> [...]
> +    ++ lib.optionals jitSupport [ llvmPackages.llvm ]
> +    ++ lib.optionals lz4Enabled [ lz4 ]
> +    ++ lib.optionals zstdEnabled [ zstd ]
> +    ++ lib.optionals enableSystemd [ systemd ]
> +    ++ lib.optionals pythonSupport [ python3 ]
> +    ++ lib.optionals gssSupport [ libkrb5 ]
> +    ++ lib.optionals stdenv.isLinux [ linux-pam ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ libossp_uuid ];

Build inputs could probably move into `generic.nix`, too. In theory, it should be independent of the builder which dependencies are used for the result. The only thing that should differ in terms of dependencies are `nativeBuildInputs`.
