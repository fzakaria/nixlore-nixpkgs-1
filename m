From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider: fix dotnet linking
Date: Fri, 08 Dec 2023 15:34:10 +0000
Message-ID: <272842.rc1420662955@nixpkgs.nixlore.dev>
In-Reply-To: <272842.rc1420567679@nixpkgs.nixlore.dev>
References: <272842@nixpkgs.nixlore.dev> <272842.rc1420567679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272842#discussion_r1420662955
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -183,12 +184,13 @@ rec {
> [...]
> -        openssl
>          libxcrypt
>          lttng-ust_2_12
>          musl
> +        openssl
> +        stdenv.cc.cc
>        ];
> +      extraLdPath = [ icu openssl ];

Looks like the rebasing of 3b53d2b1378e9c9a6aea1b9137f51bc69bc45184 went wrong. @ners Could you please include bcdfa1884623c42ed83fe541e5a60b8ee652692c in the PR?
