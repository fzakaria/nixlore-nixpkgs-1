From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 20:19:00 +0000
Message-ID: <398600.rc2042870972@nixpkgs.nixlore.dev>
In-Reply-To: <398600.patch.10303baef489@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.patch.10303baef489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2042870972
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -97,7 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>              "testautotype"
>  
> -            "testkdbx4"
> +            # FAIL!  : TestDatabase::testExternallyModified() Compared values are not the same
> +            #   Actual   (((spyFileChanged.count()))): 0
> +            #   Expected (1)                         : 1
> +            #   Loc: [/tmp/nix-build-keepassxc-2.7.10.drv-2/source/tests/TestDatabase.cpp(288)]
> +            "testdatabase"

Please squash in the previous commit.
