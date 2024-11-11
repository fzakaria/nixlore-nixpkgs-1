From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfdt: init at 0.3
Date: Mon, 11 Nov 2024 16:39:42 +0000
Message-ID: <322590.rc1836941240@nixpkgs.nixlore.dev>
In-Reply-To: <322590.patch.1ea385dfb1a2@nixpkgs.nixlore.dev>
References: <322590@nixpkgs.nixlore.dev> <322590.patch.1ea385dfb1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322590#discussion_r1836941240
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfdt/default.nix b/pkgs/development/python-modules/pyfdt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/superna9999/pyfdt";
> +    description = "Flattened device tree parser";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ralismark ];
> +  };
> +}

```suggestion
{
  lib,
  bison,
  buildPythonPackage,
  fetchFromGitHub,
  flex,
  pytestCheckHook,
  setuptools,
}:

buildPythonPackage rec {
  pname = "pyfdt";
  version = "0.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "superna9999";
    repo = "pyfdt";
    rev = "refs/tags/pyfdt-${version}";
    hash = "sha256-x5RQI4giQVywCbBSL5MOpa2k0E88gj+NDRMjoja4rQM=";
    fetchSubmodules = true;
  };

  build-system = [ setuptools ];

  nativeCheckInputs = [ flex bison ];

  checkPhase = ''
    runHook preCheck
    bash tests/do_tests.bash
    runHook postCheck
  '';

  # https://github.com/superna9999/pyfdt/issues/21
  # dtc-parser.tab.o:/build/source/tests/dtc/dtc-parser.tab.c:1079: multiple definition of `yylloc'
  doCheck = false;

  pythonImportsCheck = [ "pyfdt" ];

  meta = {
    homepage = "https://github.com/superna9999/pyfdt";
    description = "Flattened device tree parser";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ ralismark ];
  };
}
```
