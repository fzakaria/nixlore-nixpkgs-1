From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solana-agave: init at 2.1.21
Date: Mon, 21 Apr 2025 17:41:59 +0000
Message-ID: <394782.rc2052764373@nixpkgs.nixlore.dev>
In-Reply-To: <394782.patch.51ccfe27916a@nixpkgs.nixlore.dev>
References: <394782@nixpkgs.nixlore.dev> <394782.patch.51ccfe27916a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394782#discussion_r2052764373
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ];
> +  buildInputs =
> +    [
> +      openssl
> +      libz
> +      rustPlatform.bindgenHook
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ]
```
