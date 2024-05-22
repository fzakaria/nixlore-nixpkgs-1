From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvc5: add python package
Date: Wed, 22 May 2024 08:05:13 +0000
Message-ID: <311171.rc1609488190@nixpkgs.nixlore.dev>
In-Reply-To: <311171.rc1608866522@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev> <311171.rc1608866522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171#discussion_r1609488190
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cvc5/default.nix b/pkgs/applications/science/logic/cvc5/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, flex, cadical, symfpu, gmp, python3, gtest, libantlr3c, antlr3_4, boost, jdk, pythonBindings ? false }:
> +
> +with lib;

Having all the dependencies on one line makes the diff appear as if the entire line has deleted and added back again, whereas in reality only `pythonBindings` has been added. 

This is why modern formatting styles (like `nixfmt-rfc-style`) put a newline between every dependency, so that additions like these are much easier to read. [Example](https://github.com/pluiedev/nixpkgs/blob/f7c5d7966670a65b45306aecf7eb209bbb1686fb/pkgs/by-name/nz/nzp-fteqw/package.nix#L1-L40)
