From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db4: fix configure with llvm
Date: Sun, 23 Jun 2024 07:35:06 +0000
Message-ID: <320187.rc1649986446@nixpkgs.nixlore.dev>
In-Reply-To: <320187.patch.227afde6d8ee@nixpkgs.nixlore.dev>
References: <320187@nixpkgs.nixlore.dev> <320187.patch.227afde6d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320187#discussion_r1649986446
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
> @@ -67,7 +67,8 @@ stdenv.mkDerivation (rec {
>        (if compat185 then "--enable-compat185" else "--disable-compat185")
>      ]
>      ++ lib.optional dbmSupport "--enable-dbm"
> -    ++ lib.optional stdenv.isFreeBSD "--with-pic";
> +    ++ lib.optional stdenv.isFreeBSD "--with-pic"
> +    ++ (drvArgs.configureFlags or []);

```suggestion
    ++ lib.optionals stdenv.isFreeBSD [ "--with-pic" ]
    ++ (drvArgs.configureFlags or []);
```
