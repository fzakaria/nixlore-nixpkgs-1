From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 01:18:29 +0000
Message-ID: <413095.rc2119815591@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2119815591
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    # LTO brings up overall build time, but results in much smaller
> +    # binaries for all users and the cache.
> +    "-DUSE_LTO=ON"
> +
> +    # FIXME: why can't openssl be found automatically?
> +    "-DOPENSSL_CRYPTO_LIBRARY=${openssl.out}/lib/libcrypto.so"
> +    "-DOPENSSL_SSL_LIBRARY=${openssl.out}/lib/libssl.so"

[nitpick] Use `${openssl}` (the default output) or rely on pkg-config to locate OpenSSL libraries instead of `${openssl.out}` to follow Nix conventions.
```suggestion
    # Use pkg-config to locate OpenSSL libraries dynamically.
    "-DOPENSSL_CRYPTO_LIBRARY=$(pkg-config --variable=libdir openssl)/libcrypto.so"
    "-DOPENSSL_SSL_LIBRARY=$(pkg-config --variable=libdir openssl)/libssl.so"
```
