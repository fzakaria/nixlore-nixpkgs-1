From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Thu, 04 Jul 2024 07:48:22 +0000
Message-ID: <324471.rc1665284212@nixpkgs.nixlore.dev>
In-Reply-To: <324471.rc1665226679@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev> <324471.rc1665226679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#discussion_r1665284212
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
> @@ -67,8 +67,7 @@ stdenv.mkDerivation (rec {
>        (if compat185 then "--enable-compat185" else "--disable-compat185")
>      ]
>      ++ lib.optional dbmSupport "--enable-dbm"
> -    ++ lib.optional stdenv.isFreeBSD "--with-pic"
> -    ++ (drvArgs.configureFlags or []);
> +    ++ lib.optional stdenv.isFreeBSD "--with-pic";

It's totally fine and optional, no worries.
