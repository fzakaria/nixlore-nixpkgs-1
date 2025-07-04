From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgns: init at 4.5.0
Date: Fri, 04 Jul 2025 03:52:52 +0000
Message-ID: <422205.rc2184264595@nixpkgs.nixlore.dev>
In-Reply-To: <422205.patch.c49a11ff5b96@nixpkgs.nixlore.dev>
References: <422205@nixpkgs.nixlore.dev> <422205.patch.c49a11ff5b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422205#discussion_r2184264595
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgns/package.nix b/pkgs/by-name/cg/cgns/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    (lib.cmakeBool "CGNS_ENABLE_HDF5" true)
> +    (lib.cmakeBool "HDF5_NEED_MPI" hdf5.mpiSupport)
> +    (lib.cmakeBool "CGNS_BUILD_CGNSTOOLS" withTools)
> +    (lib.cmakeBool "CGNS_ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "CGNS_BUILD_SHARED" (!stdenv.hostPlatform.isStatic))
> +  ];
> +
> +  doCheck = true;

Try adding `nativeCheckInputs = [ ctestCheckHook ];`.
