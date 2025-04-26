From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Sat, 26 Apr 2025 22:01:35 +0000
Message-ID: <396553.rc2061633398@nixpkgs.nixlore.dev>
In-Reply-To: <396553.patch.fd47d5d6b204@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev> <396553.patch.fd47d5d6b204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#discussion_r2061633398
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6799,10 +6799,7 @@ with pkgs;
>    open-watcom-bin-unwrapped = callPackage ../development/compilers/open-watcom/bin.nix { };
>    open-watcom-bin = wrapWatcom open-watcom-bin-unwrapped { };
>  
> -  ponyc = callPackage ../development/compilers/ponyc {
> -    # Upstream pony no longer supports GCC
> -    stdenv = llvmPackages.stdenv;
> -  };
> +  ponyc = callPackage ../development/compilers/ponyc { };

This would seem like a candidate for a move to by-name.
