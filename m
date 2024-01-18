From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simulide: add generic builder for other versions
Date: Thu, 18 Jan 2024 16:50:38 +0000
Message-ID: <281649.rc1457727502@nixpkgs.nixlore.dev>
In-Reply-To: <281649.rc1457551828@nixpkgs.nixlore.dev>
References: <281649@nixpkgs.nixlore.dev> <281649.rc1457551828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281649#discussion_r1457727502
X-GitHub-Login: TomaSajt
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

Maybe I could separate the versions into different small `.nix` files, and call them one-by-one by path in `all-packages.nix`. Though I am not sure if that would solve the issue completely, because the generic builder currently uses packages from the same place for all versions.
