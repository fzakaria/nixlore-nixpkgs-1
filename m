From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: 202402 -> 202405
Date: Thu, 20 Jun 2024 04:22:16 +0000
Message-ID: <321143.rc1646911022@nixpkgs.nixlore.dev>
In-Reply-To: <321143.patch.24efbe2c36e5@nixpkgs.nixlore.dev>
References: <321143@nixpkgs.nixlore.dev> <321143.patch.24efbe2c36e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321143#discussion_r1646911022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -48,29 +46,27 @@ edk2 = stdenv.mkDerivation rec {
> [...]
> +    postFetch = ''
> +      rm -rf $out/CryptoPkg/Library/OpensslLib/openssl
> +      mkdir -p $out/CryptoPkg/Library/OpensslLib/openssl
> +      tar --strip-components=1 -xf ${buildPackages.openssl.src} -C $out/CryptoPkg/Library/OpensslLib/openssl
> +
> +      # Fix missing INT64_MAX include that edk2 explicitly does not provide
> +      # via it's own <stdint.h>. Let's pull in openssl's definition instead:
> +      sed -i $out/CryptoPkg/Library/OpensslLib/openssl/crypto/property/property_parse.c \

This maybe look a bit simpler, but don't we have now to re-fetch everytime, we want to patch anything? An alternative would be to move modifications to patchPhase instead.
