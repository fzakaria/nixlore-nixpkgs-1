From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sun, 16 Feb 2025 08:44:44 +0000
Message-ID: <378737.rc1957272162@nixpkgs.nixlore.dev>
In-Reply-To: <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1957272162
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -1,68 +1,78 @@
> [...]
> +  sqlite,
> +  tpm2-abrmd,
> +  tpm2-pkcs11, # for passthru abrmd tests
> +  tpm2-tools,
> +  tpm2-tss,
> +  abrmdSupport ? false,
>    fapiSupport ? true,
> +  fuzz ? false,

I would suggest a more expressive name like `enableFuzzing` or something. A cursory search of nixpkgs did not reveal a common naming for such a flag.

```suggestion
  enableFuzzing ? false,
```
