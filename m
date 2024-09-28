From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Sat, 28 Sep 2024 17:47:10 +0000
Message-ID: <312381.rc1779723990@nixpkgs.nixlore.dev>
In-Reply-To: <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1779723990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,67 +1,192 @@
> [...]
> +    # let's test like done in .github/workflows/ci.yml
> +    # installing the python wrapper and the .so, both are needed to be able to test
> +    ifcopenshell_py_wrapper_path=$out/${python.sitePackages}/ifcopenshell/ifcopenshell_wrapper.py
> +    cp -v $ifcopenshell_py_wrapper_path ./ifcopenshell
> +    ifcopenshell_so_path=$out/${python.sitePackages}/ifcopenshell/_ifcopenshell_wrapper.cpython-${
> +      lib.versions.major python.version + lib.versions.minor python.version
> +    }-x86_64-linux-gnu.so
> +    cp -v $ifcopenshell_so_path ./ifcopenshell

```suggestion
    cp $out/${python.sitePackages}/ifcopenshell/_ifcopenshell_wrapper.cpython-${ib.versions.major python.version + lib.versions.minor python.version}-x86_64-linux-gnu.so ./ifcopenshell
```
we probably also want to variablize the x86_64 or just use a wildcard
