From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Fri, 21 Mar 2025 23:33:20 +0000
Message-ID: <391402.rc2008478944@nixpkgs.nixlore.dev>
In-Reply-To: <391402.rc2008471277@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.rc2008471277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2008478944
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ninja
> +    # nlohmann_json can be only discovered via cmake files
> +    cmake
> +  ] ++ (lib.optional stdenv.cc.isClang [ clang-tools ]);
> +
> +  # point 'nix edit' and ofborg at the file that defines the attribute,
> +  # not this common file.
> +  pos = builtins.unsafeGetAttrPos "version" args;

https://github.com/nixos/nixpkgs/blob/05c1f927c632bf443a03dc6313e8f2915cc91078/pkgs/stdenv/generic/make-derivation.nix#L537-L542 yeah. huh. TIL. neat.
