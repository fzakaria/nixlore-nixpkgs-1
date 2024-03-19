From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: Correct wrong documentation in `getLib` etc
Date: Tue, 19 Mar 2024 02:07:27 +0000
Message-ID: <286518.rc1529582835@nixpkgs.nixlore.dev>
In-Reply-To: <286518.rc1479902326@nixpkgs.nixlore.dev>
References: <286518@nixpkgs.nixlore.dev> <286518.rc1479902326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286518#discussion_r1529582835
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1070,30 +1070,29 @@ rec {
>      else concatMapStringsSep "." escapeNixIdentifier path;
>  
>  
> -  /* Get a package output.
> +  /* Get the output derivation with specific name of a package.

note that while `pkgs.openssl.bin.drvPath == pkgs.openssl.doc.drvPath`, `pkgs.openssl.bin.outPath != pkgs.openssl.doc.outPath`.

this is because a single derivation can build multiple outputs.

and if i'm not mistaken, the nix definition of a package is based off of the nixpkgs idea of a package.
