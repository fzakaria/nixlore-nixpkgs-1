From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sun, 16 Feb 2025 10:37:56 +0000
Message-ID: <378737.rc1957294390@nixpkgs.nixlore.dev>
In-Reply-To: <378737.rc1957271906@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.rc1957271906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1957294390
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -113,12 +138,18 @@ stdenv.mkDerivation rec {
>        --prefix PATH : ${lib.makeBinPath [ tpm2-tools ]}
>    '';
>  
> -  meta = with lib; {
> +  passthru = {
> +    tests.tpm2-pkcs11-abrmd = tpm2-pkcs11.override {
> +      abrmdSupport = true;
> +    };

Sadly they are not stable yet :(
