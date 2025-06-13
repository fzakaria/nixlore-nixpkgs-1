From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst: init at 2.0.0
Date: Fri, 13 Jun 2025 10:56:27 +0000
Message-ID: <415201.rc2144770971@nixpkgs.nixlore.dev>
In-Reply-To: <415201.rc2144703682@nixpkgs.nixlore.dev>
References: <415201@nixpkgs.nixlore.dev> <415201.rc2144703682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415201#discussion_r2144770971
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +      })
> +    ]
> +    ++ lib.optional mpiSupport mpi;
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
> +    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")

See 
https://gitlab.kitware.com/paraview/catalyst/-/blob/master/cmake/cDirectories.cmake?ref_type=heads#L17-L20
