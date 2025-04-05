From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Sat, 05 Apr 2025 20:03:25 +0000
Message-ID: <391950.rc2029959100@nixpkgs.nixlore.dev>
In-Reply-To: <391950.rc2029923376@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev> <391950.rc2029923376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2029959100
X-GitHub-Login: wolfgangwalther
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

Ah, right we should do that as well. Will do a follow up!
