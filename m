From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] addDriverRunpath: init
Date: Sat, 25 Nov 2023 05:04:13 +0000
Message-ID: <269475.rc1404733702@nixpkgs.nixlore.dev>
In-Reply-To: <269475.patch.20f5e3a13745@nixpkgs.nixlore.dev>
References: <269475@nixpkgs.nixlore.dev> <269475.patch.20f5e3a13745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269475#discussion_r1404733702
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -226,6 +226,12 @@ with pkgs;
> [...]
>    chkservice = callPackage ../tools/admin/chkservice { };
>  
> +  # addDriverRunpath is the preferred package name, as this enables
> +  # many more scenarios than just opengl now.
> +  addDriverRunpath = callPackage ../build-support/add-driver-runpath { };
> +
> +  # addOpenGLRunpath should be added to aliases.nix after the 24.05 branch-off.
> +  # Post 24.11 branch-off, this should throw an error in aliases.nix.

This is possible to do programmatically.
