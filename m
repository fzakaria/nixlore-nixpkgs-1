From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustmission: init at 0.3.3
Date: Tue, 25 Jun 2024 20:47:08 +0000
Message-ID: <322474.rc1653539001@nixpkgs.nixlore.dev>
In-Reply-To: <322474.patch.d9cea410c227@nixpkgs.nixlore.dev>
References: <322474@nixpkgs.nixlore.dev> <322474.patch.d9cea410c227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322474#discussion_r1653539001
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustmission/package.nix b/pkgs/by-name/ru/rustmission/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-dLddB+YA1uC8CVMVI1aVo1oMufxRupW26hGkb8796Ek=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

based on the CI error, I guess `nix-init`'s suggestion was insufficient.

```suggestion
    ++ lib.optionals stdenv.isDarwin [
      darwin.apple_sdk.frameworks.CoreFoundation
      darwin.apple_sdk.frameworks.Security
      darwin.apple_sdk.frameworks.SystemConfiguration
    ];
```
