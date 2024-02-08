From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix buils against `openssl-3.0.13`
Date: Thu, 08 Feb 2024 16:32:30 +0000
Message-ID: <287266.rc1483270700@nixpkgs.nixlore.dev>
In-Reply-To: <287266.patch.7b01dd0370f6@nixpkgs.nixlore.dev>
References: <287266@nixpkgs.nixlore.dev> <287266.patch.7b01dd0370f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287266#discussion_r1483270700
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -59,6 +59,11 @@ edk2 = stdenv.mkDerivation rec {
>      mkdir -p $out/CryptoPkg/Library/OpensslLib/openssl
>      tar --strip-components=1 -xf ${buildPackages.openssl.src} -C $out/CryptoPkg/Library/OpensslLib/openssl
>      chmod -R +w $out/
> +
> +    # Fix missing INT64_MAX include that edk2 explicitly does not provide
> +    # via it's own <stdint.h>. Let's pull in openssl's definition instead:
> +    sed -i $out/CryptoPkg/Library/OpensslLib/openssl/crypto/property/property_parse.c \

Thank you <3.
