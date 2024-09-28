From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Sat, 28 Sep 2024 17:48:56 +0000
Message-ID: <312381.rc1779724418@nixpkgs.nixlore.dev>
In-Reply-To: <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1779724418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,67 +1,192 @@
> [...]
> +    "-DJSON_INCLUDE_DIR=${nlohmann_json}/include/"
>      "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
>      "-DOCC_LIBRARY_DIR=${opencascade-occt}/lib"
>      "-DOPENCOLLADA_INCLUDE_DIR=${opencollada}/include/opencollada"
>      "-DOPENCOLLADA_LIBRARY_DIR=${opencollada}/lib/opencollada"
>      "-DSWIG_EXECUTABLE=${swig}/bin/swig"
>      "-DLIBXML2_INCLUDE_DIR=${libxml2.dev}/include/libxml2"
>      "-DLIBXML2_LIBRARIES=${libxml2.out}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"

```suggestion
    "-DLIBXML2_LIBRARIES=${lib.getLib libxml2}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"
```
