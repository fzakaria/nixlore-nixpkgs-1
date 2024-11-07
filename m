From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 11:23:29 +0000
Message-ID: <353630.rc1832512288@nixpkgs.nixlore.dev>
In-Reply-To: <353630.patch.b00e0d4b1d27@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev> <353630.patch.b00e0d4b1d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#discussion_r1832512288
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      curl
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      libiconv
> +      DiskArbitration
> +      Foundation
> +    ];

I tested earlier that these can be entirely removed after https://github.com/NixOS/nixpkgs/pull/346043. I mention it now because since you are moving this package to by-name, removing these inputs also means you can remove the entry entirely from all-packages.nix.
