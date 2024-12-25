From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: onnx-simplifier
Date: Wed, 25 Dec 2024 00:34:04 +0000
Message-ID: <368031.c2561509120@nixpkgs.nixlore.dev>
In-Reply-To: <368031@nixpkgs.nixlore.dev>
References: <368031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368031#issuecomment-2561509120
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on a way to write a derivation for it myself for a project of mine but i had some issues.

This is a python package that also compiles cpp with cmake and utilizes couple of submodules.

First of all this project has submodules but it references them using ssh. Nix couldnt fetch this source with the submodules so i had to fork the repository and change the `.gitmodules`. I suspect one could do this with using patches 

After that i couldnt get past this error:

One cmake recipe tries to download abseil-cpp, but there is no internet access during build process in nix so it doesnt work. I couldnt figure out how could i get past this.

Here is my current progress:
```
onnxsim = pkgs.python3Packages.buildPythonPackage {
  pname = "onnxsim";
  version = "0.4.36";
  src = pkgs.fetchFromGitHub {
    owner = "osbm";
    repo = "onnx-simplifier";
    rev = "v0.4.36";
    fetchSubmodules = true;
    sha256 = "sha256-quuTuMlHyMCw7fgDm0MwnFPXq4RJ2zUZJTwNc0chUh4=";
  };
  propagatedBuildInputs = with pkgs.python3Packages; [
    numpy
  ];

  nativeBuildInputs = with pkgs; [
    cmake
    abseil-cpp
    python3Packages.setuptools
  ];
};

```
