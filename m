From: "tcb678" <tcb678@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ultralytics (Python Library)
Date: Wed, 15 Jan 2025 21:07:15 +0000
Message-ID: <308154.c2593937763@nixpkgs.nixlore.dev>
In-Reply-To: <308154@nixpkgs.nixlore.dev>
References: <308154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308154#issuecomment-2593937763
X-GitHub-Login: tcb678
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar setup worked for me.  Here are copies of two files I use with my flake:

ultralytics.nix:

```
{ pkgs }:
let
  ultralytics-thop = pkgs.callPackage ./ultralytics-thop.nix {};
in
  pkgs.python3Packages.buildPythonPackage rec {
  pname = "ultralytics";
  version = "8.3.61";
  src = pkgs.python3Packages.fetchPypi {
    inherit pname version;
    sha256 = "6cbed15f2447ff93d37cafa61f1816ca5bf333bec8b73a2379ea8e87cdc5ccaf";
  };
  pyproject = true;
  propagatedBuildInputs = with pkgs.python3Packages; [
    requests
    numpy
    setuptools
    matplotlib
    numpy
    opencv-python
    pandas
    pillow
    psutil
    py-cpuinfo
    pyyaml
    scipy
    seaborn
    torch
    torchvision
    tqdm
    ultralytics-thop
  ];
  preBuild = ''
    sed -i '/torchvision>=0.9.0/d' pyproject.toml
  '';
  nativeBuildInputs = with pkgs.python3Packages; [
    setuptools 
    pip 
  ];
  meta = {
    description = "Ultralytics";
    homepage = "https://github.com/ultralytics/ultralytics";
    license = pkgs.lib.licenses.mit;
    platforms = pkgs.lib.platforms.all;
  };
}
```

ultralytics-thop.nix:

```
{ pkgs }:
  pkgs.python3Packages.buildPythonPackage rec {
  pname = "ultralytics_thop";
  version = "2.0.13";
  src = pkgs.python3Packages.fetchPypi {
    inherit pname version;
    sha256 = "afd71619b61aa1d11858d69fff29c1c1e438a1c76bc274e0eaa040548627c384";
  };
  pyproject = true;
  propagatedBuildInputs = with pkgs.python3Packages; [
    numpy
    setuptools
    torch
  ];
  nativeBuildInputs = with pkgs.python3Packages; [
    setuptools 
    pip 
  ];
  meta = {
    description = "Ultralytics";
    homepage = "https://github.com/ultralytics/ultralytics-thop";
    license = pkgs.lib.licenses.mit;
    platforms = pkgs.lib.platforms.all;
  };
}
```

I'm pretty poor with Nix so there may be cleaner ways to achieve this but after deploying them I was able to successfully test ultralytics/yolo.
