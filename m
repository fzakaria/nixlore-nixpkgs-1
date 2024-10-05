From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Sat, 05 Oct 2024 18:01:27 +0000
Message-ID: <312381.rc1788654622@nixpkgs.nixlore.dev>
In-Reply-To: <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1788654622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,67 +1,196 @@
> [...]
>      "-DUSERSPACE_PYTHON_PREFIX=ON"
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DBUILD_IFCPYTHON=ON"
> +    "-DCITYJSON_SUPPORT=OFF"
> +    "-DEIGEN_DIR=${eigen}/include/eigen3"
> +    "-DJSON_INCLUDE_DIR=${nlohmann_json}/include/"
>      "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
>      "-DOCC_LIBRARY_DIR=${opencascade-occt}/lib"

```suggestion
    "-DOCC_LIBRARY_DIR=${lib.getLib opencascade-occt}/lib"
```
