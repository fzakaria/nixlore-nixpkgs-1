From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 16:46:38 +0000
Message-ID: <383165.rc2252028601@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2250040493@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2250040493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2252028601
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -56,7 +56,7 @@
>    gmp,
>  
>    # If enabled, use -fPIC when compiling static libs.
> -  enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform,
> +  enableRelocatedStaticLibs ? !stdenv.targetPlatform.canExecute stdenv.hostPlatform,

I can't really tell - let me rephrase the question: Why are we disabling `-fPIC` when `targetPlatform != hostPlatform`? Aka, what is it about cross-compiling that requires us to disable this?
