From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sat, 15 Feb 2025 20:34:37 +0000
Message-ID: <378737.rc1957186822@nixpkgs.nixlore.dev>
In-Reply-To: <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1957186822
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -15,48 +16,59 @@
> [...]
>    abrmdSupport ? true,
> -  tpm2-abrmd ? null,
>    fapiSupport ? true,
> +  fuzz ? false,
>  }:
>  
> -stdenv.mkDerivation rec {
> +clangStdenv.mkDerivation rec {

```suggestion
clangStdenv.mkDerivation (finalAttrs: {
```
