From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] argc: support cross-compilation
Date: Sun, 28 Apr 2024 09:35:30 +0000
Message-ID: <305729.rc1582071151@nixpkgs.nixlore.dev>
In-Reply-To: <305729.patch.c00d9adbaf76@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev> <305729.patch.c00d9adbaf76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729#discussion_r1582071151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4183,7 +4183,9 @@ with pkgs;
>  
>    aptdec = callPackage ../development/libraries/aptdec { };
>  
> -  argc = callPackage ../development/tools/argc { };
> +  argc = callPackage ../by-name/ar/argc/package.nix {
> +    nixpkgsFun = args: import ./. ({ inherit config overlays; } // args);

I don't think we should do that here. Evaluating nixpkgs is very expensive.
