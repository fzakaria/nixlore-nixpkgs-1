From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcl: 2.6.14 -> 2.7.0pre34
Date: Mon, 20 Jan 2025 03:20:41 +0000
Message-ID: <372536.rc1921740241@nixpkgs.nixlore.dev>
In-Reply-To: <372536.patch.8cf2aaa3e18d@nixpkgs.nixlore.dev>
References: <372536@nixpkgs.nixlore.dev> <372536.patch.8cf2aaa3e18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372536#discussion_r1921740241
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
> @@ -26,11 +26,13 @@ assert stdenv.cc.libc != null;
> [...]
> +  version = "2.7.0pre34";
>  
> -  src = fetchurl {
> -    url = "mirror://gnu/gcl/gcl-${version}.tar.gz";
> -    hash = "sha256-CfNBfFEqoXM6Y4gJ06Y6wpDuuUSL6CeV9bZoG9MHNFo=";
> +  src = fetchgit {
> +    # url = "mirror://gnu/gcl/gcl-${version}.tar.gz";
> +    url = "git://git.savannah.gnu.org/gcl.git/";

I think there's a fetcher for this which uses the http archive endpoint https://github.com/nixos/nixpkgs/blob/8ac4a94f1b25a84c8bb5498cb4204dc5c2dd27ab/pkgs/top-level/all-packages.nix#L638 it seems unused in nixpkgs but if it works this would be a good occasion to use it.
