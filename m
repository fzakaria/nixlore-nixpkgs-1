From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simulide: add generic builder for other versions
Date: Thu, 18 Jan 2024 14:49:59 +0000
Message-ID: <281649.rc1457551828@nixpkgs.nixlore.dev>
In-Reply-To: <281649.patch.bf4060fe2485@nixpkgs.nixlore.dev>
References: <281649@nixpkgs.nixlore.dev> <281649.patch.bf4060fe2485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281649#discussion_r1457551828
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39673,7 +39673,10 @@ with pkgs;
>  
>    appcsxcad = libsForQt5.callPackage ../applications/science/electronics/appcsxcad { };
>  
> -  simulide = libsForQt5.callPackage ../applications/science/electronics/simulide { };
> +  inherit (libsForQt5.callPackage ../applications/science/electronics/simulide { })

Ideally we should use callPackages (notices the s) here for override to properly work, but I don't know how to make it work with libsForQt5.
