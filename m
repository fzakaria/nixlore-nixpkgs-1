From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sat, 15 Feb 2025 20:41:15 +0000
Message-ID: <378737.rc1957187748@nixpkgs.nixlore.dev>
In-Reply-To: <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev> <378737.patch.1488556bd438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#discussion_r1957187748
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -15,48 +16,59 @@
>    python3,
>    glibc,
>    libyaml,
> +  cmocka,
>    abrmdSupport ? true,

I personally would prefer to disable user‐resource manager support by default in favour of the kernel‐space one. You can ensure that the other code paths get tested regularly with a passthrough test.

```suggestion
  abrmdSupport ? false,
```
