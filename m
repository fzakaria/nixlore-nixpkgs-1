From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable ipv6 on darwin
Date: Wed, 27 Dec 2023 16:50:37 +0000
Message-ID: <277078.rc1437151369@nixpkgs.nixlore.dev>
In-Reply-To: <277078.patch.d823335b8034@nixpkgs.nixlore.dev>
References: <277078@nixpkgs.nixlore.dev> <277078.patch.d823335b8034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277078#discussion_r1437151369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -133,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "--without-ca-path"
>      ] ++ lib.optionals (!gnutlsSupport && !opensslSupport && !wolfsslSupport && !rustlsSupport) [
>        "--without-ssl"
> -    ];
> +    ] ++ lib.optionals ipv6Support [ "--enable-ipv6" ];

use
```nix
(lib.enableFeature ipv6Support "ipv6")
```
instead so when `ipv6Support` is false `--disable-ipv6` will be passed to configure. seems like the different platforms have different ipv6 defaults.
