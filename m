From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sun, 16 Feb 2025 07:50:21 +0000
Message-ID: <378737.rc1957262932@nixpkgs.nixlore.dev>
In-Reply-To: <378737.rc1957187078@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.rc1957187078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1957262932
X-GitHub-Login: numinit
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

The fuzz tests need it, but the fuzz tests currently fail. I just cased it out.
