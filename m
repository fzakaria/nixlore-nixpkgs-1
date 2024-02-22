From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Thu, 22 Feb 2024 20:08:31 +0000
Message-ID: <287864.rc1499879488@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.8c85a5534086@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.8c85a5534086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1499879488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pythonImportsCheck = [
> +    "import_expression"
> +    "import_expression._codec"
> +  ];
> +  propagatedBuildInputs = [ astunparse ];
> +  nativeBuildInputs = [ setuptools ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pytestFlagsArray = [ "tests.py" ];

```suggestion
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ioistired";
    repo = "import-expression-parser";
    rev = "refs/tags/v${version}";
    hash = "sha256-mll2NePB7fthzltLOk6D9BgaDpH6GaW4psqcGun/0qM=";
  };

  patches = [
    (fetchpatch {
      url = "https://github.com/ioistired/import-expression-parser/commit/3daf968c3163b64685aa529740e132f0df5ab262.patch";
      hash = "sha256-2Ubv3onor2D26udZbDDMb3iNLopEIRnIcO/X6WUVmJU=";
    })
  ];

  nativeBuildInputs = [
    setuptools
  ];

  propagatedBuildInputs = [
    astunparse
  ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  pytestFlagsArray = [ "tests.py" ];

  pythonImportsCheck = [
    "import_expression"
    "import_expression._codec"
  ];

```
it would be great, if we could keep the more standard formatting used in python packages
