From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems, test.cross.sanity: add test case for #264989
Date: Sat, 04 Nov 2023 04:24:39 +0000
Message-ID: <264992.rc1382331578@nixpkgs.nixlore.dev>
In-Reply-To: <264992.rc1381406727@nixpkgs.nixlore.dev>
References: <264992@nixpkgs.nixlore.dev> <264992.rc1381406727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264992#discussion_r1382331578
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -134,6 +134,7 @@ let
>      pkgs.pkgsMusl.stdenv
>      pkgs.pkgsLLVM.stdenv
>      pkgs.pkgsStatic.bash
> +    #pkgs.pkgsCross.gnu64_simplekernel.bash   # https://github.com/NixOS/nixpkgs/issues/264989

> Could we use pkgsLLVM or something instead so we don't need to use a new example?

Unfortunately `pkgsLLVM` doesn't demonstrate the problem:

This will succeed:

@ofborg build pkgsLLVM.bash

This will fail:

@ofborg build pkgsCross.gnu64_simplekernel.bash
