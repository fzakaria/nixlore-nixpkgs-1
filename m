From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Fri, 04 Apr 2025 20:35:51 +0000
Message-ID: <391950.rc2029405803@nixpkgs.nixlore.dev>
In-Reply-To: <391950.rc2024327766@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev> <391950.rc2024327766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2029405803
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -409,6 +409,9 @@ let
>  
>            # Stop lib depending on the -dev output of llvm
>            remove-references-to -t ${llvmPackages.llvm.dev} "$out/lib/llvmjit${dlSuffix}"

This clearly shows that I didn't test `pkgsStatic`, yet. Will do that and then see what to do. Hopefully it still builds with clang now.
