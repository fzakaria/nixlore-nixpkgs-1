From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Wed, 18 Sep 2024 13:49:10 +0000
Message-ID: <312381.rc1765098575@nixpkgs.nixlore.dev>
In-Reply-To: <312381.rc1761352332@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.rc1761352332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1765098575
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,62 +1,178 @@
> [...]
> +    cd cmake
> +  '';
> +
> +  # let's test like done in .github/workflows/ci.yml
> +  checkPhase = ''
> +    cd ../../src/ifcopenshell-python
> +    # installing the python wrapper and the .so, both are needed to be able to test
> +    ifcopenshell_py_wrapper_path=$(find $out -name ifcopenshell_wrapper.py)

I've replaced these 2 finds by a path calculated from the python version.
