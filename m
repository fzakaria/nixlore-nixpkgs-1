From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Sat, 28 Sep 2024 17:47:49 +0000
Message-ID: <312381.rc1779724119@nixpkgs.nixlore.dev>
In-Reply-To: <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1779724119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,67 +1,192 @@
> [...]
> +    "-DHDF5_LIBRARIES=${hdf5.out}/lib/libhdf5_cpp.so;${hdf5.out}/lib/libhdf5.so;${zlib.out}/lib/libz.so;${libaec.out}/lib/libaec.so;" # /usr/lib64/libsz.so;"
> +  ];
> +
> +  preConfigure = ''
> +    pushd src/ifcopenshell-python
> +    # The build process is here: https://github.com/IfcOpenShell/IfcOpenShell/blob/v0.8.0/src/ifcopenshell-python/Makefile#L131
> +    # NOTE: it has changed a *lot* between 0.7.0 and 0.8.0, it *may* change again (look for mathutils and basically all the things this Makefile does manually)
> +    substituteInPlace pyproject.toml --replace-fail "0.0.0" "${version}"

This should be done in postPatch
