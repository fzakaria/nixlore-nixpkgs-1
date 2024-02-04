From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix build on musl
Date: Sun, 04 Feb 2024 12:22:38 +0000
Message-ID: <286244.rc1477302625@nixpkgs.nixlore.dev>
In-Reply-To: <286244.rc1477277898@nixpkgs.nixlore.dev>
References: <286244@nixpkgs.nixlore.dev> <286244.rc1477277898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286244#discussion_r1477302625
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -25,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = lib.optional stdenv.hostPlatform.isMusl
> +    ./libgudev-disable-test-double.patch # disable a tests that requires a correct implementation of locales
> +  ;
> +
> +  postPatch = ''
> +    substituteInPlace tests/meson.build --replace "LD_PRELOAD=libumockdev-preload.so.0" "LD_PRELOAD=${lib.getLib (umockdev.__spliced.buildHost or umockdev)}/lib/libumockdev-preload.so.0"

Can confirm that removing the spliced there does not result in depending on multiple versions of umockdev:

```
[yuka@yuyu:~/proj/nixpkgs]$ nix why-depends --derivation -f . pkgsCross.musl64.libgudev pkgsCross.musl64.umockdev
/nix/store/36xmgdaz614a7bw7j7vdf6v8bg7470i2-libgudev-x86_64-unknown-linux-musl-238.drv
└───/nix/store/bq5nys9g190jg00hfnlymw5kszd2xz52-umockdev-x86_64-unknown-linux-musl-0.17.18.drv

[yuka@yuyu:~/proj/nixpkgs]$ nix why-depends --derivation -f . pkgsCross.musl64.libgudev umockdev
'pkgsCross.musl64.libgudev' does not depend on 'umockdev'

[yuka@yuyu:~/proj/nixpkgs]$ 
```
