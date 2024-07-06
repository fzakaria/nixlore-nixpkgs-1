From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 19:21:56 +0000
Message-ID: <307880.rc1667416809@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667406198@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667406198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667416809
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/by-name/ld/ld64/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
> @@ -0,0 +1,311 @@
> [...]
> ++    }
> ++    const struct ccdigest_info* di = ccsha256_di();
> ++
> ++    ccdigest_di_decl(_di, ctx);
> ++    ccdigest_init(di, ctx);
> ++    ccdigest_update(di, ctx, count, bytes);
> ++    ccdigest_final(di, ctx, digest);
> ++}

There are two sets of shims: `CCDigest`, and `ccsha1_di` and `ccsha256_di`.

* Both `ccsha256_di` and `CCDigest` are used directly in [`OutputFile.cpp`](https://github.com/apple-oss-distributions/ld64/blob/47f477cb721755419018f7530038b272e9d0cdea/src/ld/OutputFile.cpp).
* `ccsha1_di` and `ccsha256_di` are referenced in [libcodedirectory.cpp](https://github.com/apple-oss-distributions/ld64/blob/47f477cb721755419018f7530038b272e9d0cdea/src/ld/libcodedirectory.c#L465-L471).

The goal is not to modify Apple’s code when using the shims (because that defeats the point), so dropping the `ccsha1_di` and `ccsha256_di` implementations is not really an option.


[1]: https://developer.apple.com/documentation/technotes/tn3126-inside-code-signing-hashes
