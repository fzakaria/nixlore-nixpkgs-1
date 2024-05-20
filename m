From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 10:43:48 +0000
Message-ID: <294504.rc1606584911@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1605800850@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1605800850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1606584911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -54,10 +61,29 @@ let
> [...]
> +      disallowedRequisites = [
> +        stdenv'.cc
> +      ] ++ lib.optionals jitSupport [
> +        llvmPackages.llvm.out
> +        llvmPackages.llvm.dev
> +      ];
> +    };
> +    outputChecks.lib = {

Right, we should add this for the `dev` output, too.
