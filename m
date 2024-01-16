From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-validator: 1.10 -> 1.16
Date: Tue, 16 Jan 2024 04:40:14 +0000
Message-ID: <280118.rc1452920388@nixpkgs.nixlore.dev>
In-Reply-To: <280118.patch.5c5c0fba212f@nixpkgs.nixlore.dev>
References: <280118@nixpkgs.nixlore.dev> <280118.patch.5c5c0fba212f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280118#discussion_r1452920388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
> @@ -66,19 +77,30 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # Require this on darwin otherwise the compiler starts rambling about missing
> +  # cmath functions
> +  CPPFLAGS=lib.optionals stdenv.isDarwin "-isystem ${lib.getDev libcxx}/include/c++/v1";
> +  LDFLAGS=lib.optionals stdenv.isDarwin "-L${lib.getLib libcxx}/lib";
> +
> +  # If set, always finds OpenSSL in the system, even if the vendored feature is enabled.
> +  OPENSSL_NO_VENDOR = 1;
> +

```suggestion
  env = {
    # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
    # try to build RocksDB from source.
    ROCKSDB_LIB_DIR = "${lib.getLib rocksdb}/lib";
    
    # If set, always finds OpenSSL in the system, even if the vendored feature is enabled.
    OPENSSL_NO_VENDOR = "1";
  } // lib.optionalAttrs stdenv.isDarwin {
    # Require this on darwin otherwise the compiler starts rambling about missing
    # cmath functions
    CPPFLAGS = "-isystem ${lib.getDev libcxx}/include/c++/v1";
    LDFLAGS = "-L${lib.getLib libcxx}/lib";
  };

```

env should be under the env attribute.

the libcxx seems odd -- it should also be located under `stdenv.cc.libcxx`
