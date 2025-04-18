From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-bootstrap-tools-cross: add loongarch64-unknown-linux-gnu
Date: Fri, 18 Apr 2025 07:48:09 +0000
Message-ID: <399167.rc2050291586@nixpkgs.nixlore.dev>
In-Reply-To: <399167.patch.53ede10393cb@nixpkgs.nixlore.dev>
References: <399167@nixpkgs.nixlore.dev> <399167.patch.53ede10393cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399167#discussion_r2050291586
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
> @@ -86,6 +84,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +          # gettext wants this gconv module to check the correctness of iconv in stage 1
> +          # gettext-runtime/m4/iconv.m4:176
> +          # "Test against HP-UX 11.11 bug: No converter from EUC-JP to UTF-8 is provided."
> +          mkdir -p $out/lib/gconv
> +          cp -d ${libc.out}/lib/gconv/EUC-JP.so $out/lib/gconv
> +          cp -d ${libc.out}/lib/gconv/gconv-modules $out/lib/gconv
> +          cp -d -r ${libc.out}/lib/gconv/gconv-modules.d $out/lib/gconv

Alternatively we can patch out this test in gettext, but this is probably the only place missing iconv modules, so not very worthy (this adds ~24k in uncompressed output)
