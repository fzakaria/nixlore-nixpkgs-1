From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libgit2: 1.8.4 -> 1.9.0 (also pygit2 update)
Date: Tue, 21 Jan 2025 22:18:17 +0000
Message-ID: <373096.rc1924433933@nixpkgs.nixlore.dev>
In-Reply-To: <373096.rc1924426918@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev> <373096.rc1924426918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096#discussion_r1924433933
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -44,11 +45,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # openbsd headers fail with default c90
> +    "-DCMAKE_C_STANDARD=99"
>    ];
>  
>    nativeBuildInputs = [ cmake python3 pkg-config ];
>  
> -  buildInputs = [ zlib libssh2 openssl pcre2 llhttp ]
> +  buildInputs = [ zlib libssh2 openssl pcre2 llhttp http-parser ]

`http-parser` is deprecated and unmaintained, so if it’s a choice between that and `llhttp`, we should choose the latter.
