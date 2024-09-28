From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Sat, 28 Sep 2024 17:48:46 +0000
Message-ID: <312381.rc1779724377@nixpkgs.nixlore.dev>
In-Reply-To: <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1779724377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,67 +1,192 @@
> [...]
>      "-DLIBXML2_INCLUDE_DIR=${libxml2.dev}/include/libxml2"
>      "-DLIBXML2_LIBRARIES=${libxml2.out}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    "-DGMP_LIBRARY_DIR=${gmp.out}/lib/"
> +    "-DMPFR_LIBRARY_DIR=${mpfr.out}/lib/"
> +    # HDF5 support is currently not optional, see https://github.com/IfcOpenShell/IfcOpenShell/issues/1815
> +    "-DHDF5_SUPPORT=ON"
> +    "-DHDF5_INCLUDE_DIR=${hdf5.dev}/include/"
> +    "-DHDF5_LIBRARIES=${hdf5.out}/lib/libhdf5_cpp.so;${hdf5.out}/lib/libhdf5.so;${zlib.out}/lib/libz.so;${libaec.out}/lib/libaec.so;" # /usr/lib64/libsz.so;"

```suggestion
    "-DHDF5_LIBRARIES=${lib.getLib hdf5}/lib/libhdf5_cpp.so;${lib.getLib hdf5}/lib/libhdf5.so;${lib.getLib zlib}/lib/libz.so;${lib.getLib libaec}/lib/libaec.so;"
```
