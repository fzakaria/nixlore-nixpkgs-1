From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Mon, 23 Sep 2024 03:01:49 +0000
Message-ID: <325318.c2367152495@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2367152495
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be having a very similar problem with my system (x86_64). I'm trying to use a custom openssl, so a lot of packages have to be rebuilt. I ran into this issue because the package ibm-sw-tpm2 is being built as i686-linux and is throwing the error "Ossl library is using a different radix". It seems like many packages are being built as i686, because the dependencies of ibm-sw-tpm2 are also being built that way. Currently I can't rebuild my system without removing the custom openssl.

```
error: builder for '/nix/store/j3q651dsnqkkirar8926fz256qa3940l-ibm-sw-tpm2-1682.drv' failed with exit code 2;
       last 10 log lines:
       > TpmToOsslMath.h:107:9: note: '#pragma message: The value of SIXTY_FOUR_BIT: SIXTY_FOUR_BIT'
       >   107 | #pragma message "The value of SIXTY_FOUR_BIT: " XSTR(SIXTY_FOUR_BIT)
       >       |         ^~~~~~~
       > TpmToOsslMath.h:108:9: note: '#pragma message: The value of SIXTY_FOUR_BIT_LONG: '
       >   108 | #pragma message "The value of SIXTY_FOUR_BIT_LONG: " XSTR(SIXTY_FOUR_BIT_LONG)
       >       |         ^~~~~~~
       > TpmToOsslMath.h:113:5: error: #error Ossl library is using different radix
       >   113 | #   error Ossl library is using different radix
       >       |     ^~~~~
       > make: *** [makefile:89: ACTCommands.o] Error 1
       For full logs, run 'nix log /nix/store/j3q651dsnqkkirar8926fz256qa3940l-ibm-sw-tpm2-1682.drv'.
error: 1 dependencies of derivation '/nix/store/1gdcnh6cj8w1k5y32ai14xgdzicn4z4f-tpm2-tss-4.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b9j619q08bxgsda0hj0z82z1klbk6fni-systemd-256.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rbhlz27s25x124yx8ljgbgpiml15a9m2-at-spi2-core-2.52.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/35wls0ms0rim93vm09qf713apbilxpcs-cups-2.4.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vwmlwzh1jrlfcsjqw9d16hyrsagr7xvy-gamemode-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fmmkqsw5jxjhxaj6m1jlxzjbnvyxsl54-pipewire-1.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5rm1wk5z10d86qh82h0s9ai66kwwxwyp-etc-alsa-conf.d-49-pipewire-modules.conf.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-git-minimal-2.46.0.drv-2/build/git-2.46.0': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-edk2-202408-unvendored-src.drv-3/build/source/SecurityPkg/DeviceSecurity/SpdmLib/libspdm/os_stub/openssllib/openssl/fuzz/corpora/asn1': Directory not empty
error: 1 dependencies of derivation '/nix/store/b8iihwswa5afhq01hhx0v8bijjdncv18-gamemode-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g27gs8gcpwr6781khcig8jybra777la7-gtk+3-3.24.43.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4x34kv4snya4g50i7s1klvazwkssg8jp-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zs3227b13yffp9fn4r4m0plc8ln0cv4m-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/drnmm13klh9is8qbfs12h6dypll92119-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-cdrtools-3.02a09.drv-4/build/cdrtools-3.02/RULES': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-coreutils-full-9.5.drv-6/build/coreutils-9.5': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-ghc-9.6.6.drv-6/build/ghc-9.6.6-source/libraries': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-glslang-14.3.0.drv-3/build': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-boost-1.81.0.drv-6/build/boost_1_81_0/boost/fusion/container': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-dbus-cplusplus-0.9.0.drv-1/build/libdbus-c++-0.9.0': Directory not empty
error: 1 dependencies of derivation '/nix/store/xmdshb98l0gyml0aiarbjiliqmnvi48w-libdecor-0.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ljr7xvsjvqj2dsrf0x5ml34d3dxs9k7h-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h3h5a4zzkjc6zf74nbf6fpxg4xr1pjdd-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7i43hwg9q8f1k8xfkgjd7m9p3n6lds1a-nixos-system-jupiter-24.11.20240919.c04d565.drv' failed to build
```

For some reason, /nix/store/fmmkqsw5jxjhxaj6m1jlxzjbnvyxsl54-pipewire-1.2.3.drv is the last to be i686-linux, and then /nix/store/b8iihwswa5afhq01hhx0v8bijjdncv18-gamemode-1.8.2.drv is x86_64-linux as usual.
