From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 03:57:35 +0000
Message-ID: <281320.rc1454518115@nixpkgs.nixlore.dev>
In-Reply-To: <281320.rc1454483644@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.rc1454483644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1454518115
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  cmakeFlags = let
> +      libExt = stdenv.hostPlatform.extensions.sharedLibrary;
> +   in [
> +    "-DOPENSSL_CRYPTO_LIBRARY=${openssl.out}/lib/libcrypto${libExt}"
> +    "-DOPENSSL_SSL_LIBRARY=${openssl.out}/lib/libssl${libExt}"

for darwin this path expects a .dylib for x86_64 a .so
should I remove it?
I also tried it in darwin but I think more testing is required ( worked fine in my m1 mac )
