From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python packages for Apache ADBC
Date: Mon, 13 May 2024 16:30:45 +0000
Message-ID: <311407.c2108156446@nixpkgs.nixlore.dev>
In-Reply-To: <311407@nixpkgs.nixlore.dev>
References: <311407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311407#issuecomment-2108156446
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to install them in a flake with:

```
(python3.withPackages ( python-pkgs: let
  adbc-driver-manager = python-pkgs.buildPythonPackage rec {
    pname = "adbc_driver_manager";
    version = "0.11.0";
    format = "wheel";

    doCheck = false;
    src = python-pkgs.fetchPypi {
      inherit pname version format;
      dist = "cp311";
      python = "cp311";
      abi = "cp311";
      platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
      sha256 = "sha256-bhWC60UyupxcDhPH3sYQAm3G3IPAUM7pszIJ1o8IsF4=";
    };
  };
  adbc-driver-sqlite = python-pkgs.buildPythonPackage rec {
    pname = "adbc_driver_sqlite";
    version = "0.11.0";
    format = "wheel";

    doCheck = false;
    src = python-pkgs.fetchPypi {
      inherit pname version format;
      dist = "py3";
      python = "py3";
      abi = "none";
      platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
      sha256 = "sha256-bazbckm+VAoe3TatTzxtKnwbbzdCx4Yjnr5gfuXPKYs=";
    };
  };
in [
  adbc-driver-manager
  adbc-driver-sqlite
])
```
