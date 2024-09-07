From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.4.3 -> 0.5.1
Date: Sat, 07 Sep 2024 14:26:19 +0000
Message-ID: <340311.rc1748135395@nixpkgs.nixlore.dev>
In-Reply-To: <340311.patch.9727552c1059@nixpkgs.nixlore.dev>
References: <340311@nixpkgs.nixlore.dev> <340311.patch.9727552c1059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340311#discussion_r1748135395
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
> @@ -25,22 +27,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      "curve25519-dalek-4.1.3" = "sha256-bPh7eEgcZnq9C3wmSnnYv0C4aAP+7pnwk9Io29GrI4A=";
> +      "presage-0.6.2" = "sha256-t9t8ecPtefI/jYlk+Ul8WdgH26VJIkfMptbKxprekS0=";
>        "qr2term-0.3.1" = "sha256-U8YLouVZTtDwsvzZiO6YB4Pe75RXGkZXOxHCQcCOyT8=";
>      };
>    };
>  
> -  nativeBuildInputs = [ protobuf ];
> +  nativeBuildInputs = [ protobuf perl ];

Is this for OpenSSL? If so, it's better to set `OPENSSL_NO_VENDOR = true`, to use the version from Nixpkgs.
