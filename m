From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: NVIDIA NeMo python module
Date: Sat, 06 Sep 2025 20:23:39 +0000
Message-ID: <261494.c3263184634@nixpkgs.nixlore.dev>
In-Reply-To: <261494@nixpkgs.nixlore.dev>
References: <261494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261494#issuecomment-3263184634
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone wants to PR it I got it to work for CPU speech to text with this code:
```nix
  lilcom = final.python3.pkgs.buildPythonPackage rec {
    pname = "lilcom";
    version = "1.6";
    doCheck = false;
    src = final.fetchFromGitHub {
      owner = "danpovey";
      repo = "lilcom";
      rev = "v${version}";
      hash = "sha256-e3JWUNkot+M76zJDVMNvxgJvF01Bvo0G1Ox5ID369FM=";
    };
    pyproject = true;
    build-system = [
      final.python3.pkgs.setuptools
      final.python3.pkgs.pybind11
      final.cmake
    ];

    dontUseCmakeConfigure = true;

    postPatch = "substituteInPlace CMakeLists.txt --replace 'include(pybind11)' 'find_package(pybind11 REQUIRED)'";

    propagatedBuildInputs = with final.python3.pkgs; [
      numpy
    ];
  };

  lhotse = final.python3.pkgs.buildPythonPackage rec {
    pname = "lhotse";
    version = "1.30.3";
    doCheck = false;
    src = final.fetchFromGitHub {
      owner = "lhotse-speech";
      repo = "lhotse";
      rev = "v${version}";
      hash = "sha256-aU+xPtUFFt5n3jY/pX9bbNr1SLfc85ITh8hcjQaJRr4=";
    };
    pyproject = true;
    build-system = [ final.python3.pkgs.setuptools ];

    LHOTSE_PREPARING_RELEASE = true;

    propagatedBuildInputs = with final.python3.pkgs; [
      audioread
      soundfile
      click
      cytoolz
      intervaltree
      numpy
      pyyaml
      tabulate
      torch
      tqdm
      lilcom
    ];
  };

  nemo = final.python3.pkgs.buildPythonPackage rec {
    pname = "nemo";
    version = "2.4.0";
    doCheck = false;
    src = final.fetchFromGitHub {
      owner = "NVIDIA-NeMo";
      repo = "NeMo";
      rev = "v${version}";
      hash = "sha256-iPA4Diav89b9OptOjvAh8bOT9DIJrZeDLowet58fRa4=";
    };
    pyproject = true;
    build-system = [ final.python3.pkgs.setuptools ];

    propagatedBuildInputs = with final.python3.pkgs; [
      fsspec
      huggingface-hub
      numba
      numpy
      onnx
      protobuf
      python-dateutil
      ruamel-yaml
      scikit-learn
      tensorboard
      text-unidecode
      torch
      tqdm
      wget
      wrapt

      hydra-core
      lightning
      einops
      transformers
      sentencepiece
      pandas
      jiwer
      librosa
      webdataset
      pyannote-core
      pyannote-metrics
      ipython
      datasets
      editdistance

      lhotse
    ];

    pythonRelaxDeps = [
      "fsspec"
      "protobuf"
    ];
  };
```

can be used as a starting point
