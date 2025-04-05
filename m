From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 05 Apr 2025 16:55:57 +0000
Message-ID: <391950.rc2029923376@nixpkgs.nixlore.dev>
In-Reply-To: <391950.patch.9f3bea8dca5d@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev> <391950.patch.9f3bea8dca5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2029923376
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -172,51 +172,67 @@ let
> [...]
> +              "out"
> +              "dev"
> +              "doc"
> +              "man"
> +            ] ++ lib.optionals jitSupport [ "jit" ];
> +            disallowedRequisites = [
> +              stdenv'.cc
> +              llvmPackages.llvm.out

We also want to make sure then that `llvmPackages.llvm.lib` isn't leaked into this output, right?
