From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Mon, 23 Oct 2023 07:46:25 +0000
Message-ID: <262594.rc1368250199@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367977864@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367977864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1368250199
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -5,37 +5,55 @@
>  , autoreconfHook
>  , util-linux
>  , openssl
> +, variant ? "all"
> +, extraFlags ? [ "--enable-pkcs11" "--enable-writedup" ]

Moved the 'default' flags to the actual derivation like the rest, as it's only useful in the 'all' variant anyway.
Instead allows `extraConfigureFlags` like the name implies.
