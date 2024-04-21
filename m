From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 21 Apr 2024 06:52:06 +0000
Message-ID: <294504.rc1573641638@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1573435980@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1573435980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573641638
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -54,10 +61,19 @@ let
> [...]
> +    outputs = [ "out" "dev" "doc" "lib" "man" ];
> +    outputChecks.out = {
> +      disallowedReferences = [ "dev" "doc" "man" ];
> +      disallowedRequisites = [ stdenv'.cc llvmPackages.llvm.out llvmPackages.llvm.dev ];
> +    };
> +    outputChecks.lib = {
> +      disallowedReferences = [ "out" "dev" "doc" "man" ];
> +      disallowedRequisites = [ stdenv'.cc llvmPackages.llvm.out llvmPackages.llvm.dev ];

Fixed!
