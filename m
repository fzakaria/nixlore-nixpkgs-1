From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Thu, 04 Jul 2024 07:34:53 +0000
Message-ID: <324471.rc1665267479@nixpkgs.nixlore.dev>
In-Reply-To: <324471.rc1665226679@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev> <324471.rc1665226679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#discussion_r1665267479
X-GitHub-Login: paparodeo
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

so this change is just a revert of the previous workaround for pkgsLLVM so i'd prefer to leave as is (it is the first commit). my change is the 2nd commit which modifies the patch. in general, i do try to prefer optionals over optional.
