From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: split dev outputs from runtime
Date: Wed, 18 Jun 2025 14:46:43 +0000
Message-ID: <417077.rc2154810092@nixpkgs.nixlore.dev>
In-Reply-To: <417077.rc2149320973@nixpkgs.nixlore.dev>
References: <417077@nixpkgs.nixlore.dev> <417077.rc2149320973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417077#discussion_r2154810092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
> @@ -23,12 +24,14 @@ mkMesonLibrary (finalAttrs: {
> [...]
> +
>    buildInputs =
>      [
>        brotli
>      ]
>      ++ lib.optional (lib.versionAtLeast version "2.27") [
> -      libblake3
> +      (lib.getDev libblake3)

It somehow works for brotli, no idea what is different to libblake3. I tried adding the lib output but no change.

Doing ``nix-shell -A nixVersions.nix_2_29.libs.nix-util`` reveals that the buildInput is build wrong ``buildInputs=/nix/store/slqvy0fgnwmvaq3bxmrvqclph8x909i2-brotli-1.1.0-dev /nix/store/37axr9bpv45nl0hya4pk1kdqsblyhm7f-libblake3-1.8.2 /nix/store/f8n0pjndsxh76x7sv9n5x397rlrgx24p-libsodium-1.0.20-dev /nix/store/kcgqglb4iax0zh5jlrxmjdik93wlgsrq-openssl-3.4.1-dev /nix/store/fdnys4hjcm28i40b7gxi2whzkvfbhjjm-libcpuid-0.8.0``
