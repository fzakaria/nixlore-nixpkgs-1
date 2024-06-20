From: "orahcio" <orahcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.photutils
Date: Thu, 20 Jun 2024 19:10:20 +0000
Message-ID: <321298.c2181357624@nixpkgs.nixlore.dev>
In-Reply-To: <321298@nixpkgs.nixlore.dev>
References: <321298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321298#issuecomment-2181357624
X-GitHub-Login: orahcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could to built here withou errors from source, just the 1.11.0 version, it is not the latest one. My nix block:
```nix
photutils = pkgs.python312Packages.buildPythonPackage rec {
  propagatedBuildInputs = with pkgs.python312Packages;[
    numpy
    astropy
    # Requires
    setuptools-scm
    cython
    astropy-extension-helpers
  ];
  pname = "photutils";
  version = "1.11.0";
  format = "pyproject";
  src = pkgs.python312Packages.fetchPypi {
    inherit pname version;
    sha256 = "ee709d090bac2bc8b8b317078c87f9c4b6855f6f94c2f7f2a93ab5b8f8375597";
  };
};
```
