From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Mon, 16 Sep 2024 16:28:26 +0000
Message-ID: <312381.rc1761470222@nixpkgs.nixlore.dev>
In-Reply-To: <312381.rc1761352332@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.rc1761352332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1761470222
X-GitHub-Login: Artturin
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

> It depends on the current python version (it's in `$out/lib/python-<version>` or something like that). I just found it more complicated to parse `python --version` to extract the version number and then build the path, but maybe there's a simpler way to get the current python lib folder?

You mean `python.sitePackages`?
```
nix-repl> python3.sitePackages
"lib/python3.12/site-packages"
```
