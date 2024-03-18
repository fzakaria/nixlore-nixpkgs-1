From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: exclude question mark from derivation names
Date: Mon, 18 Mar 2024 22:04:46 +0000
Message-ID: <297042.rc1529344992@nixpkgs.nixlore.dev>
In-Reply-To: <297042.patch.4cd876e9fac1@nixpkgs.nixlore.dev>
References: <297042@nixpkgs.nixlore.dev> <297042.patch.4cd876e9fac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297042#discussion_r1529344992
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1010,7 +1010,7 @@ rec {
>         => "-nix-store-2g75chlbpxlrqn15zlby2dfh8hr9qwbk-hello-2.10"
>    */
>    sanitizeDerivationName =
> -  let okRegex = match "[[:alnum:]+_?=-][[:alnum:]+._?=-]*";
> +  let okRegex = match "[[:alnum:]+_=-][[:alnum:]+._=-]*";

This regex is only used for an early return if the string is already a valid derivation name. By making it match less derivation names, the result is not affected:
```
nix-repl> lib.strings.sanitizeDerivationName "?"     
"?"
```

To actually make it work you need to also change a regex further down.
