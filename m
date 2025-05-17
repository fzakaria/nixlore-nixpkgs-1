From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasso: fix build with gcc14
Date: Sat, 17 May 2025 12:58:30 +0000
Message-ID: <407938.rc2094116671@nixpkgs.nixlore.dev>
In-Reply-To: <407938.patch.37385d91928f@nixpkgs.nixlore.dev>
References: <407938@nixpkgs.nixlore.dev> <407938.patch.37385d91928f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407938#discussion_r2094116671
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasso/package.nix b/pkgs/by-name/la/lasso/package.nix
> @@ -32,6 +32,15 @@ stdenv.mkDerivation rec {
> [...]
> +    ./fix-gcc14-implicit-function-declaration.diff
> +    # Fix GCC 14 incompatible pointer
> +    ./fix-gcc14-incompatible-pointer.diff
> +    # Fix GCC 14 int-conversion (xmlsec)
> +    (fetchpatch {
> +      url = "https://git.entrouvert.org/entrouvert/lasso/commit/66c9f50f1f6b00d621a9a0ca2f924875f94d14ae.patch";
> +      hash = "sha256-UkWxznKx2xAbjY29+NQ+cjIDhWLuyoWsmBTSiLUxWgU=";
> +    })

```suggestion
    })
```
Some trailing whitespace hiding here :eyes:
