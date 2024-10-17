From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: avoid using system curl on darwin
Date: Thu, 17 Oct 2024 22:20:52 +0000
Message-ID: <300521.c2420720146@nixpkgs.nixlore.dev>
In-Reply-To: <300521@nixpkgs.nixlore.dev>
References: <300521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300521#issuecomment-2420720146
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep running into this -- seeing it currently on nixpkgs/master on 15.0.1 with a `hello world`.

```
$ nix build
error: builder for '/nix/store/x3sjibwjcswc1ba6pwgvq66cm4rxaknp-cargo-1.81.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > /private/tmp/nix-build-cargo-1.81.0.drv-0/rustc-1.81.0-src/src/tools/cargo /private/tmp/nix-build-cargo-1.81.0.drv-0/rustc-1.81.0-src
       > cargoBuildHook flags: -j 8 --target aarch64-apple-darwin --offline --profile release
       > Auto configuration failed
       > 8415638080:error:02FFF001:system library:func(4095):Operation not permitted:/AppleInternal/Library/BuildRoots/e0873e53-5185-11ef-9a51-9ab6d782fe32/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/cryp
to/bio/bss_file.c:122:fopen('/private/etc/ssl/openssl.cnf', 'rb')
       > 8415638080:error:20FFF002:BIO routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/e0873e53-5185-11ef-9a51-9ab6d782fe32/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3/crypto/bio/bss
_file.c:127:
       > 8415638080:error:0EFFF002:configuration file routines:CRYPTO_internal:system lib:/AppleInternal/Library/BuildRoots/e0873e53-5185-11ef-9a51-9ab6d782fe32/Library/Caches/com.apple.xbs/Sources/libressl/libressl-3.3
/crypto/conf/conf_def.c:202:
       For full logs, run 'nix log /nix/store/x3sjibwjcswc1ba6pwgvq66cm4rxaknp-cargo-1.81.0.drv'.
error: 1 dependencies of derivation '/nix/store/6n9hmr939cxz33jgzv2202c6lb5fs3az-auditable-cargo-1.81.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vn99iixzmbma0lzwdwhgv03nlf1rapp9-cargo-build-hook.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hw2hx3zykk35ap1wsabf4vh3vqy4fslp-cargo-auditable-0.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jla48zs65pk5257714pm35yw9dfkyzpk-cargo-auditable-0.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nfa5zkzhdk28lsnnavi34lqmvhf6mn9g-auditable-cargo-1.81.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8hnj40zvjkdn7dcaxbwg7cnb8jv092h-auditable-cargo-bootstrap-1.80.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/53vb7bmqrgzqzfj4a52w6ldj355vlc0z-foo-0.0.1.drv' failed to build
$ nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/x2qbrd60nz1y86ha15k7mkc2i1d7xb37-source`
```
