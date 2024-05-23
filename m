From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.135.2 -> 0.136.2
Date: Thu, 23 May 2024 06:35:30 +0000
Message-ID: <313886.c2126338880@nixpkgs.nixlore.dev>
In-Reply-To: <313886@nixpkgs.nixlore.dev>
References: <313886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313886#issuecomment-2126338880
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, it fails to build with:

```
...
   Compiling time-macros v0.2.14
  running cd "/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f8fa9dd3486cd27f/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f8fa9dd3486cd27f/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-dso" "no-shared" "no-ssl3" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-gdwarf-4" "-fno-omit-frame-pointer" "-m64"

  --- stderr
  thread 'main' panicked at /build/cargo-vendor-dir/openssl-src-300.2.3+3.2.1/src/lib.rs:611:9:



  Error configuring OpenSSL build:
      Command: cd "/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f8fa9dd3486cd27f/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f8fa9dd3486cd27f/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-dso" "no-shared" "no-ssl3" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-gdwarf-4" "-fno-omit-frame-pointer" "-m64"
      Failed to execute: No such file or directory (os error 2)
```
