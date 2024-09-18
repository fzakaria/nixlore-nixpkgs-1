From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Wed, 18 Sep 2024 13:50:00 +0000
Message-ID: <312381.rc1765099977@nixpkgs.nixlore.dev>
In-Reply-To: <312381.rc1761351684@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.rc1761351684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1765099977
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,62 +1,178 @@
> [...]
> +    cp -v $ifcopenshell_py_wrapper_path ./ifcopenshell
> +    ifcopenshell_so_path=$(find $out -name "*ifcopenshell_wrapper*.so")
> +    cp -v $ifcopenshell_so_path ./ifcopenshell
> +    pushd ../../test
> +    PYTHONPATH=../src/ifcopenshell-python/ python tests.py
> +    popd
> +    # like make test-safe, but also ignoring test/test_open.py which segfaults (this needs to be investigated)
> +    pytest -p no:pytest-blender test --ignore=test/util/test_shape_builder.py --ignore=test/test_open.py

I've kept the `python tests.py` thing in a `preCheck`, and used `pytestCheckHook`. Can you check if the way I did it is ok? I'm not quite sure...
