From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Mon, 07 Apr 2025 09:15:37 +0000
Message-ID: <396751.rc2030823162@nixpkgs.nixlore.dev>
In-Reply-To: <396751.patch.e3807568adf0@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev> <396751.patch.e3807568adf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#discussion_r2030823162
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
> @@ -80,12 +80,14 @@ chosenStdenv.mkDerivation (finalAttrs: {
>      [
>        (lib.enableFeature finalAttrs.doCheck "unit")
>        (lib.enableFeature finalAttrs.doCheck "integration")
> +
> +      # Strangely, it uses --with-fapi=yes|no instead of a normal configure flag.
> +      (lib.withFeatureAs true "fapi" (if fapiSupport then "yes" else "no"))

This feels a bit less convoluted, but I believe that this a matter of taste:

```suggestion
      "--with-fapi=${if fapiSupport then "yes" else "no"}"
```
