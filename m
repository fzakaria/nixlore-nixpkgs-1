From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sun, 16 Feb 2025 08:49:02 +0000
Message-ID: <378737.rc1957272984@nixpkgs.nixlore.dev>
In-Reply-To: <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1957272984
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -1,68 +1,78 @@
> [...]
>  
> -  configureFlags = lib.optionals (!fapiSupport) [
> -    # Note: this will be renamed to with-fapi in next release.
> -    "--enable-fapi=no"
> -  ];
> +  configureFlags =
> +    [
> +      "--enable-unit"

```suggestion
      (lib.enableFeature "unit" finalAttrs.doCheck)
```
