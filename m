From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Mon, 12 Aug 2024 20:15:43 +0000
Message-ID: <334216.rc1714318564@nixpkgs.nixlore.dev>
In-Reply-To: <334216.patch.403a85adaa46@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev> <334216.patch.403a85adaa46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#discussion_r1714318564
X-GitHub-Login: drupol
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

Is `preBuild` meant to be a string or a list?

If it's a list, I would prefer to use `lib.optionals`.
If it's a string, then `lib.optionalString` should be used.
