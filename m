From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sat, 21 Dec 2024 20:23:10 +0000
Message-ID: <367011.rc1894682805@nixpkgs.nixlore.dev>
In-Reply-To: <367011.rc1894673101@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.rc1894673101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894682805
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -26,6 +26,7 @@
>    cudaPackages,
>    # Enable the Sun Grid Engine bindings
>    enableSGE ? false,
> +  enablePRRTE ? true,

Also, to clarify: `mlx` does depend on `prrte` being enabled in order to make of use `openmpi`

Without this configure flag enabled, `openmpi` doesn't build and install the `mpirun` executable, which causes the downstream `mlx` build to fail to configure MPI because it can't find the `mpirun` executable.
