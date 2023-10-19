From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Thu, 19 Oct 2023 21:51:32 +0000
Message-ID: <261848.rc1366176843@nixpkgs.nixlore.dev>
In-Reply-To: <261848.patch.2099ebdf593d@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.patch.2099ebdf593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1366176843
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -50,4 +50,33 @@ rec {
> [...]
>          lib.generators.toPretty {} val}";
>  
> +  /* Specialized `assertMsg` for checking if every one of `vals` is one of the elements
> +     of the list `xs`. Useful for checking lists of supported attributes.
> +
> +     Example:
> +       let sslLibraries = [ "libressl" "bearssl" ];
> +       in assertOneOf "sslLibraries" sslLibraries [ "openssl" "bearssl" ]

Am I reading this right?

```suggestion
       in assertEachOneOf "sslLibraries" sslLibraries [ "openssl" "bearssl" ]
```
