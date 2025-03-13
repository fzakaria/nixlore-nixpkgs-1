From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stackstac
Date: Thu, 13 Mar 2025 12:52:30 +0000
Message-ID: <389435.c2721154957@nixpkgs.nixlore.dev>
In-Reply-To: <389435@nixpkgs.nixlore.dev>
References: <389435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389435#issuecomment-2721154957
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial draft, but a test is failing

```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pdm-pep517,
  dask,
  numpy,
  pandas,
  pyproj,
  rasterio,
  xarray,
  pytestCheckHook,
  hypothesis,
}:

buildPythonPackage rec {
  pname = "stackstac";
  version = "0.5.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "gjoseph92";
    repo = "stackstac";
    tag = "v${version}";
    hash = "sha256-7mll2jiZEx0xPDATWCBgqle4I68pkL6BeTLHKRmXEss=";
  };

  build-system = [ pdm-pep517 ];

  dependencies = [
    dask
    numpy
    pandas
    pyproj
    rasterio
    xarray
  ];

  pythonImportsCheck = [ "stackstac" ];

  nativeCheckInputs = [
    pytestCheckHook
    hypothesis
  ];

  preCheck = ''
    rm stackstac/tests/test_stac_types.py # not packaged yet
  '';

  meta = {
    description = "Turn a STAC catalog into a dask-based xarray ";
    homepage = "https://stackstac.readthedocs.io";
    changelog = "https://github.com/gjoseph92/stackstac/blob/${version}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ sigmanificient ];
  };
}
```
