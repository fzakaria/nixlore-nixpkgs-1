From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Mon, 12 Aug 2024 20:17:30 +0000
Message-ID: <334216.rc1714320184@nixpkgs.nixlore.dev>
In-Reply-To: <334216.rc1714318564@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev> <334216.rc1714318564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#discussion_r1714320184
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -48,12 +48,16 @@ stdenv.mkDerivation rec {
> [...]
>    ] ++ lib.optionals stdenv.isDarwin [
>      darwin.apple_sdk.frameworks.PCSC
>      libiconv
>    ];
>  
> +  preBuild = lib.optional stdenv.isLinux ''
> +    NIX_CFLAGS_COMPILE="$(pkg-config --cflags libpcsclite) $NIX_CFLAGS_COMPILE"
> +  '';

changed to `lib.optionalString`
