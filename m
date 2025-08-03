From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Sun, 03 Aug 2025 16:28:32 +0000
Message-ID: <383165.rc2250040493@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2250040493
X-GitHub-Login: sternenseemann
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

Why would we disable `-fPIC` for dyn musl -> static musl?
