From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Sun, 16 Mar 2025 20:12:54 +0000
Message-ID: <390476.rc1997698011@nixpkgs.nixlore.dev>
In-Reply-To: <390476.patch.672437c261c9@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev> <390476.patch.672437c261c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#discussion_r1997698011
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z3/z3-cmake/package.nix b/pkgs/by-name/z3/z3-cmake/package.nix
> @@ -0,0 +1,18 @@
> +{stdenv, z3, cmake, python3}:
> +
> +stdenv.mkDerivation {
> +  inherit (z3) pname version src;

Not sure how to handle this better. This package is temporary, and can be removed after https://github.com/NixOS/nixpkgs/issues/105358

However, it is not possible to implement current z3 package using cmake, because of ocaml bindings: https://github.com/Z3Prover/z3/pull/7254

Perhaps it would be better to move this package to the same file as prusa-slicer, as the only user of this package at this moment, but it feels wrong to mix slicer and build system in the same file.
