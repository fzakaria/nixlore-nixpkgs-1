From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bcachefs-tools fails to cross-compile
Date: Mon, 24 Jun 2024 16:34:40 +0000
Message-ID: <283926.c2186976302@nixpkgs.nixlore.dev>
In-Reply-To: <283926@nixpkgs.nixlore.dev>
References: <283926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283926#issuecomment-2186976302
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to fix this partially with this diff:
> 
> ```diff
> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> index 14f668bf5b67..c3b36b15de81 100644
> --- a/pkgs/by-name/bc/bcachefs-tools/package.nix
> +++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -6,6 +6,7 @@
>    libuuid,
>    libsodium,
>    keyutils,
> +  binutils,
>    liburcu,
>    zlib,
>    libaio,
> @@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>      rustPlatform.cargoSetupHook
>      rustPlatform.bindgenHook
>      makeWrapper
> -  ];
> +  ] ++ lib.optional stdenv.isAarch64 binutils.bintools;
>  
>    buildInputs = [
>      libaio
> ```
> 
> That fixed the issue but seems like our libraries are incompatible?
> 
> ```
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -ludev: No such file or directory
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/wnl1c1dbg60i00jqpxapfd70bhm3mgq3-systemd-minimal-libs-aarch64-unknown-linux-gnu-255.6/lib/libudev.so when searching for -ludev
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/sr2520ilxww86sqscwsj7cynh38zyvxf-keyutils-aarch64-unknown-linux-gnu-1.6.3-lib/lib/libkeyutils.so when searching for -lkeyutils
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/sr2520ilxww86sqscwsj7cynh38zyvxf-keyutils-aarch64-unknown-linux-gnu-1.6.3-lib/lib/libkeyutils.a when searching for -lkeyutils
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -lkeyutils: No such file or directory
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/sr2520ilxww86sqscwsj7cynh38zyvxf-keyutils-aarch64-unknown-linux-gnu-1.6.3-lib/lib/libkeyutils.so when searching for -lkeyutils
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -laio: No such file or directory
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/wnl1c1dbg60i00jqpxapfd70bhm3mgq3-systemd-minimal-libs-aarch64-unknown-linux-gnu-255.6/lib/libudev.so when searching for -ludev
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -ludev: No such file or directory
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/wnl1c1dbg60i00jqpxapfd70bhm3mgq3-systemd-minimal-libs-aarch64-unknown-linux-gnu-255.6/lib/libudev.so when searching for -ludev
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/8rrs7z9q3ia5i5wpxfmiyh9x6ibm2ab3-liburcu-aarch64-unknown-linux-gnu-0.14.0/lib/liburcu-common.so when searching for -lurcu-common
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -lurcu-common: No such file or directory
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/8rrs7z9q3ia5i5wpxfmiyh9x6ibm2ab3-liburcu-aarch64-unknown-linux-gnu-0.14.0/lib/liburcu-common.so when searching for -lurcu-common
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/8rrs7z9q3ia5i5wpxfmiyh9x6ibm2ab3-liburcu-aarch64-unknown-linux-gnu-0.14.0/lib/liburcu.so when searching for -lurcu
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -lurcu: No such file or directory
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/8rrs7z9q3ia5i5wpxfmiyh9x6ibm2ab3-liburcu-aarch64-unknown-linux-gnu-0.14.0/lib/liburcu.so when searching for -lurcu
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/sr2520ilxww86sqscwsj7cynh38zyvxf-keyutils-aarch64-unknown-linux-gnu-1.6.3-lib/lib/libkeyutils.so when searching for -lkeyutils
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/sr2520ilxww86sqscwsj7cynh38zyvxf-keyutils-aarch64-unknown-linux-gnu-1.6.3-lib/lib/libkeyutils.a when searching for -lkeyutils
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: cannot find -lkeyutils: No such file or directory
>        >           /nix/store/wwfrj9kvfi14xclc38qfwm71ah6aawdh-binutils-2.41/bin/ld: skipping incompatible /nix/store/sr2520ilxww86sqscwsj7cynh38zyvxf-keyutils-aarch64-unknown-linux-gnu-1.6.3-lib/lib/libkeyutils.so when searching for -lkeyutils
>        >           collect2: error: ld returned 1 exit status
> ```


Something has to be substituted in the source because ar is hardcoded
