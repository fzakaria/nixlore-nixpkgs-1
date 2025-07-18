From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Fri, 18 Jul 2025 05:59:03 +0000
Message-ID: <417613.rc2215009742@nixpkgs.nixlore.dev>
In-Reply-To: <417613.rc2214918616@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev> <417613.rc2214918616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#discussion_r2215009742
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
> @@ -0,0 +1,31 @@
> +{
> +  callPackage,
> +  fetchpatch2,
> +}:
> +let
> +  mkVtk = initArgs: callPackage (import ./generic.nix initArgs) { };

IMO, neccessary to keep multi  vtk instance.
some downstream packages (e.g. gdcm) may react slow to vtk api change. While some (e.g. paraview) want's the latest vtk version.
