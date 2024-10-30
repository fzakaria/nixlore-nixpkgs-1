From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: add darwin support
Date: Wed, 30 Oct 2024 16:57:00 +0000
Message-ID: <341988.rc1823045690@nixpkgs.nixlore.dev>
In-Reply-To: <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
References: <341988@nixpkgs.nixlore.dev> <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341988#discussion_r1823045690
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
> @@ -21,9 +23,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  nativeBuildInputs = [ pkg-config makeBinaryWrapper ];
> +  nativeBuildInputs = [ makeBinaryWrapper ] ++ lib.optionals stdenv.isLinux [ pkg-config ];
>  
> -  buildInputs = [ udev ];
> +  buildInputs =
> +    lib.optionals stdenv.isLinux [ udev ]
> +    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ IOKit ]);

```suggestion
    lib.optionals stdenv.hostPlatform.isLinux [ udev ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [ IOKit ]);
```
