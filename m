From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvc5: add python package
Date: Tue, 21 May 2024 19:39:41 +0000
Message-ID: <311171.rc1608866522@nixpkgs.nixlore.dev>
In-Reply-To: <311171.patch.a01d6e9c4bdf@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev> <311171.patch.a01d6e9c4bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171#discussion_r1608866522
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

[Never, *ever*, use global `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
