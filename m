From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.noisereduce
Date: Wed, 20 Nov 2024 19:26:16 +0000
Message-ID: <351989.c2489379965@nixpkgs.nixlore.dev>
In-Reply-To: <351989@nixpkgs.nixlore.dev>
References: <351989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351989#issuecomment-2489379965
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example for nixos unstable on x86:
```nix
{
  pkgs,
  lib,
  python3Packages,
  fetchPypi,
}:
python3Packages.buildPythonPackage rec {

  pname = "noisereduce";
  version = "3.0.2";

  src = fetchPypi {
    inherit pname version;
    sha256 = "0a532d2223986e8295ae57a8f86fb4699a477636841237ffa8c323c959bd9c0b";
  };

  propagatedBuildInputs = [
    pkgs.python3Packages.numpy
    pkgs.python3Packages.scipy
    pkgs.python3Packages.librosa
    pkgs.python3Packages.tqdm
  ];

  doCheck = false;

  meta = with lib; {
    description = "Noise reduction in python using spectral gating";
    homepage = "https://github.com/timsainb/noisereduce";
    license = licenses.mit;
    maintainers = with maintainers; [ ];
  };
}
```
