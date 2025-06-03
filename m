From: "adamjhf" <adamjhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Tue, 03 Jun 2025 09:26:56 +0000
Message-ID: <409736.rc2123258548@nixpkgs.nixlore.dev>
In-Reply-To: <409736.rc2122282182@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev> <409736.rc2122282182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2123258548
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
> @@ -38,14 +40,18 @@ rustPlatform.buildRustPackage rec {
>    RUSTC_BOOTSTRAP = 1;
>    RUSTFLAGS = "--cfg=web_sys_unstable_apis";
>  
> +  # Fix for Tailwindcss v3 to use SSL on darwin during cargo leptos build
> +  OPENSSL_CONF = lib.optionalString stdenv.isDarwin "${openssl.out}/etc/ssl/openssl.cnf";

Here is the error without this:
```
       >    Compiling idmail v1.0.1 (/private/tmp/nix-build-idmail-1.0.1.drv-0/source)
       >     Finished `release` profile [optimized] target(s) in 37.94s
       >        Cargo finished cargo build --package=idmail --lib --target-dir=/private/tmp/nix-build-idmail-1.0.1.drv-0/source/target/front --target=wasm32-unknown-unknown --no-default-features --features=hydrate --release
       >        Front generating JS/WASM with wasm-bindgen
       > [swc_ecma_transforms_optimization] tree-shaker; pass=0
       >     Finished generating JS/WASM for front in 3.735190625s
       >      Command tailwindcss failed to get cache dir: Could not create dir "/homeless-shelter/Library/Caches/cargo-leptos" at `src/ext/exe.rs:201:34`
       >     Tailwind failed
       > OpenSSL configuration error:
       > 8370446080:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen('/System/Library/OpenSSL//openssl.cnf','rb')
       > 8370446080:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
       > 8370446080:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
       >
       > Error:
       >    0: Failed to build idmail
       >
       > Location:
       >    /private/tmp/nix-build-cargo-leptos-0.2.35.drv-0/source/src/command/build.rs:23
       >
       > Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
       > Run with RUST_BACKTRACE=full to include source snippets.
```

This only occurs on sandbox in darwin for me.

Let me remove this from this PR as it doesn't seem related to the cargo-leptos changes.
