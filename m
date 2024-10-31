From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: 2.4.5 -> 2.4.7
Date: Thu, 31 Oct 2024 04:08:33 +0000
Message-ID: <352434.rc1823749649@nixpkgs.nixlore.dev>
In-Reply-To: <352434.patch.563e111e6743@nixpkgs.nixlore.dev>
References: <352434@nixpkgs.nixlore.dev> <352434.patch.563e111e6743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352434#discussion_r1823749649
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -38,46 +78,54 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-libassuan-prefix=${libassuan.dev}"
> -    "--with-ksba-prefix=${libksba.dev}"
> -    "GPGRT_CONFIG=${lib.getDev libgpg-error}/bin/gpgrt-config"
> -  ]
> -  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentry.binaryPath or "bin/pinentry"}"
> -  ++ lib.optional withTpm2Tss "--with-tss=intel"
> -  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
> +  configureFlags =

```suggestion
  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-implicit-function-declaration";

  configureFlags =
```
