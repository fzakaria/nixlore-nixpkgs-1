From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: make it truly minimal
Date: Mon, 12 May 2025 15:58:19 +0000
Message-ID: <405822.rc2084999118@nixpkgs.nixlore.dev>
In-Reply-To: <405822.patch.b634edb1a422@nixpkgs.nixlore.dev>
References: <405822@nixpkgs.nixlore.dev> <405822.patch.b634edb1a422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405822#discussion_r2084999118
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -436,7 +445,11 @@ stdenv.mkDerivation (finalAttrs: {
>    configureFlags =
>      [
>        "--without-ensurepip"
> +    ]
> +    ++ optionals (withExpat) [
>        "--with-system-expat"
> +    ]
> +    ++ optionals (withMpdecimal) [

```suggestion
    ++ optionals withExpat [
      "--with-system-expat"
    ]
    ++ optionals withMpdecimal [
```

nit: unnecessary
