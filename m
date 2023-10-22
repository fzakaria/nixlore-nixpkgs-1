From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 16:37:13 +0000
Message-ID: <262594.rc1367934136@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367928920@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367928920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367934136
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,119 @@
> [...]
> +    , variant
> +    , defaultFlags ? true
> +    , enableOddCrypto ? false
> +    , extraOptions ? [ ]
> +    , extraFlags ? [ ]
> +    , enableLto ? true
> +    , extraCFLAGS ? ""
> +    , extraLDFLAGS ? ""

Indeed please ignore my unnecessary grumpiness.

With a combination of `.override` and `.overrideAttrs` you shouldn't need the helper at all. Something like `variant` could become a file-level argument with a default, allowing it to be overridden using `.override`. Perhaps `enableOddCrypto` could become a file-level argument too, but it could do with a better name because it's not obvious what it means ("odd" and "crypto" in the same sentence is a bit scary to some people).

`extraOptions` and `extraFlags` are achievable using `.overrideAttrs`. `defaultFlags` is unnecessary because they can all be removed through use of `.overrideAttrs`. `extraCFlags` and `extraLDFlags` are achievable using `.overrideAttrs`.

`enableLTO` is arguably worth making a file-level argument, overridable using `.override` because it translates into multiple `mkDerivation` arguments (not sure what the default should be but remember we want the `pkgsStatic`, `pkgsMusl` & `pkgsLLVM` variants to still build happily).

`version` and `src` are both overridable using `.overrideAttrs`, and can even be made to work "properly" if you use `finalAttrs` (see https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes) for any cross-references in the package rather than relying on `rec {` (which is evaluated at an early stage so doesn't work as well).
