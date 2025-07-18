From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Fri, 18 Jul 2025 05:38:12 +0000
Message-ID: <417613.rc2214964462@nixpkgs.nixlore.dev>
In-Reply-To: <417613.rc2214918863@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev> <417613.rc2214918863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#discussion_r2214964462
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9625,17 +9623,19 @@ with pkgs;
> [...]
> +  vtk-full = vtk.override {
> +    withQt6 = true;
> +    mpiSupport = true;
> +    pythonSupport = true;
> +  };
>  
> -  vtk_9_egl = vtk_9.override { enableEgl = true; };
> +  vtkWithQt5 = vtk.override { withQt5 = true; };

rtabmap, qcsxcad, appcsxcad, elmerfem depend on vtkWithQt5.
I am not familiar with rtabmap, qcsxcad, appcsxcad, but i am sure elmerfem require vtkWithQt5 and does not work with vtkWithQt6.
