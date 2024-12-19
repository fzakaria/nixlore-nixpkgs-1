From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Thu, 19 Dec 2024 16:07:25 +0000
Message-ID: <357673.c2554831150@nixpkgs.nixlore.dev>
In-Reply-To: <357673@nixpkgs.nixlore.dev>
References: <357673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357673#issuecomment-2554831150
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try building the package I get this error:
```
    Error failed to build app:
error: builder for '/nix/store/g9lx6nss64nis7mw3a6sw3x8l5wfi3z0-rquickshare.drv' failed with exit code 1;
       last 25 log lines:
       >   RANLIB = Some(ranlib)
       >   cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64-unknown-linux-gnu
       >   RANLIBFLAGS_x86_64-unknown-linux-gnu = None
       >   cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64_unknown_linux_gnu
       >   RANLIBFLAGS_x86_64_unknown_linux_gnu = None
       >   cargo:rerun-if-env-changed=HOST_RANLIBFLAGS
       >   HOST_RANLIBFLAGS = None
       >   cargo:rerun-if-env-changed=RANLIBFLAGS
       >   RANLIBFLAGS = None
       >   running cd "/build/source/app/main/src-tauri/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-208f7701bda20b51/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/source/app/main/src-tauri/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-208f7701bda20b51/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-dso" "no-shared" "no-ssl3" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"
       >
       >   --- stderr
       >   thread 'main' panicked at /build/cargo-deps-vendor/openssl-src-300.3.1+3.3.1/src/lib.rs:621:9:
       >
       >
       >
       >   Error configuring OpenSSL build:
       >       Command: cd "/build/source/app/main/src-tauri/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-208f7701bda20b51/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/source/app/main/src-tauri/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-208f7701bda20b51/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-dso" "no-shared" "no-ssl3" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"
       >       Failed to execute: No such file or directory (os error 2)
```

Also, may I ask why `makeDerivation` is used here instead of `buildRustPackage`?
