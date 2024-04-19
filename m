From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] crystal: 1.11 -> 1.14
Date: Fri, 19 Apr 2024 08:24:08 +0000
Message-ID: <303173.rc1572017204@nixpkgs.nixlore.dev>
In-Reply-To: <303173.patch.032dbc02dea0@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev> <303173.patch.032dbc02dea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173#discussion_r1572017204
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15546,12 +15546,14 @@ with pkgs;
> [...]
> +    crystal_1_12
>      crystal;
>  
>    crystal2nix = callPackage ../development/compilers/crystal2nix { };
>  
>    crystalline = callPackage ../development/tools/language-servers/crystalline {
> -    llvmPackages = llvmPackages_15;
> +    llvmPackages = llvmPackages_18;

Instead of manually defining it here, why not expose the used llvm through `passthru` on `crystal` and use that? This way they will always be in sync.
