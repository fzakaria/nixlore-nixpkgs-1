From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Wed, 29 Jan 2025 12:48:22 +0000
Message-ID: <377696.rc1933819432@nixpkgs.nixlore.dev>
In-Reply-To: <377696.patch.66e76afcd011@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev> <377696.patch.66e76afcd011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#discussion_r1933819432
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -47,7 +47,8 @@ let
>      ++ lib.optionals pxeSupport [ "--enable-bios-pxe" ]
>      ++ lib.concatMap uefiFlags (
>        if targets == [ ] then [ stdenv.hostPlatform.parsed.cpu.name ] else targets
> -    );
> +    )
> +    ++ [ "CC_FOR_TARGET=${llvmPackages.clang-unwrapped}" ];

```suggestion
    ++ [ "TOOLCHAIN_FOR_TARGET=${stdenv.cc.cc}" ];
```
However, it seems [freestanding-toolchain](https://github.com/osdev0/freestanding-toolchain) does not like this
```suggestion
    ++ [ "CC_FOR_TARGET=${stdenv.cc.cc}/bin/clang" ];
```
Works with current freestanding-toolchain but you should pass the rest of the tools (ar, ld, objcopy, objdump, readelf) for completeness and preventing future issues with cross compilation.
