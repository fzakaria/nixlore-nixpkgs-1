From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: copernicusmarine
Date: Mon, 02 Sep 2024 05:04:19 +0000
Message-ID: <338378.c2323820850@nixpkgs.nixlore.dev>
In-Reply-To: <338378@nixpkgs.nixlore.dev>
References: <338378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338378#issuecomment-2323820850
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cant test it properly as I dont have credentials to login, but here is a starter base:

```nix
{
  buildPythonPackage,
  fetchPypi,
  click,
  nest-asyncio,
  pystac,
  aiohttp,
  cachier,
  tqdm,
  boto3,
  certifi,
  requests,
  cftime,
  pandas,
  xarray,
  semver,
  lxml,
  zarr,
  dask,
}:

buildPythonPackage rec {
  pname = "copernicusmarine";
  version = "1.3.3";
  format = "wheel";

  src = fetchPypi {
    inherit pname version format;
    dist = "py3";
    python = "py3";
    hash = "sha256-ajU1dWIR0lJxvPwG4c6MFrm9mZo2w4Oe4cdqpEDA6iE=";
  };

  dependencies = [
    click
    nest-asyncio
    pystac
    aiohttp
    cachier
    tqdm
    boto3
    certifi
    requests
    cftime
    pandas
    xarray
    semver
    lxml
    zarr
    dask
  ];
}
```
