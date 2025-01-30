From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pflotran: init at 6.0.1
Date: Thu, 30 Jan 2025 16:01:07 +0000
Message-ID: <377999.rc1935869973@nixpkgs.nixlore.dev>
In-Reply-To: <377999.rc1935830961@nixpkgs.nixlore.dev>
References: <377999@nixpkgs.nixlore.dev> <377999.rc1935830961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377999#discussion_r1935869973
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  script, that is merely named configure. Consequently, many common mechanism
> +  don't work. Thus, we need to help make to figure out some include and library
> +  paths.
> +  */
> +  preConfigure = ''
> +    substituteInPlace src/pflotran/makefile \
> +      --subst-var-by "HDF5_FORTRAN_LIBS" "${lib.getLib hdf5}/lib" \
> +      --subst-var-by "HDF5_FORTRAN_INCLUDE" "${lib.getDev hdf5}/include"

Oh I wish they did. But the HDF5 linking in the Makefile is incredibly broken. They are required here.
