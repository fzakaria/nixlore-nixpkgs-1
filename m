From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tribler: fix runtime failure; libtorrent-rasterbar-2_0_x, libtorrent-rasterbar-1_2_x: migrate to pkgs/by-name
Date: Mon, 08 Jul 2024 00:06:35 +0000
Message-ID: <325297.rc1667798970@nixpkgs.nixlore.dev>
In-Reply-To: <325297.rc1667791321@nixpkgs.nixlore.dev>
References: <325297@nixpkgs.nixlore.dev> <325297.rc1667791321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325297#discussion_r1667798970
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6883,7 +6883,7 @@ self: super: with self; {
>  
>    libtmux = callPackage ../development/python-modules/libtmux { };
>  
> -  libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { inherit python; })).python;

Probably not, I can remove it.
I just left it in because I wasn't sure if it was necessary to ensure that the `python3` that's passed in matches the python version of the package set. (Since we're not `callPackage`-ing here.)
