From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bochs: refactor
Date: Mon, 13 May 2024 08:18:46 +0000
Message-ID: <307276.rc1598061871@nixpkgs.nixlore.dev>
In-Reply-To: <307276.patch.91c8f450d7cd@nixpkgs.nixlore.dev>
References: <307276@nixpkgs.nixlore.dev> <307276.patch.91c8f450d7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307276#discussion_r1598061871
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
> @@ -60,80 +67,86 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.enableFeature (!stdenv.isDarwin) "es1370")
> +    (lib.enableFeature (!stdenv.isDarwin) "ne2000")
> +    (lib.enableFeature (!stdenv.isDarwin) "plugins")
> +    (lib.enableFeature (!stdenv.isDarwin) "pnic")
> +    (lib.enableFeature (!stdenv.isDarwin) "sb16")
>    ];
>  
> +  outputs = [ "out" "lib" "doc" "man" ];

```suggestion
  outputs = [ "out" "doc" "man" ] ++ lib.optionals (!stdenv.isDarwin) [ "lib" ];
```

For unbreaking on aarch64-darwin.
