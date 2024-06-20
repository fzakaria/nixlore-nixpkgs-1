From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: 202402 -> 202405
Date: Thu, 20 Jun 2024 13:53:31 +0000
Message-ID: <321143.rc1647619102@nixpkgs.nixlore.dev>
In-Reply-To: <321143.rc1646911022@nixpkgs.nixlore.dev>
References: <321143@nixpkgs.nixlore.dev> <321143.rc1646911022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321143#discussion_r1647619102
X-GitHub-Login: adamcstephens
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

Yeah, `nix-update` doesn't know how to handle the source hash not being in `src`. 

```
nix_update.errors.UpdateError: Could not find a url in the derivations src attribute
```

I think our options are either:

1. Move back to the separate `runCommand` wrapper we had before this PR, and write a custom update script
2. Accept that we'll have to re-fetch the source if we want to modify the content in that previous `runCommand` (e.g. the openssl replacement I put in `postFetch` and you moved to `postPatch`)
