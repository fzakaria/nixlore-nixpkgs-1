From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ultimate Vocal Remover
Date: Sun, 18 Aug 2024 18:26:45 +0000
Message-ID: <281567.c2295349694@nixpkgs.nixlore.dev>
In-Reply-To: <281567@nixpkgs.nixlore.dev>
References: <281567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281567#issuecomment-2295349694
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my best attempt so far, I got the window to open!

![image](https://github.com/user-attachments/assets/9f4f3207-4e37-475d-b5fa-774c3034e5b4)


```nix
let 
  pkgs-pinned = fetchTarball
    "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
in
{ pkgs ? import (pkgs-pinned) { } }:

pkgs.callPackage (
{
  lib,
  python311Packages,
  fetchPypi,
  fetchFromGitHub,
}:

let
  pypkgs = python311Packages;

  kthread = pypkgs.buildPythonPackage {
    pname = "kthread";
    version = "0.2.3-unstable-2022-02-20";
    pyproject = true;

    src = fetchFromGitHub {
      owner = "munshigroup";
      repo = "kthread";
      rev = "bd20bb0ddd02fdd8ae0ee7f38c509f3e3e403b54";
      hash = "sha256-CKpbKBYz0oHSHHBSDSwqZ7SIjhidVjMQAgNayzwb76I=";
    };

    build-system = [ pypkgs.setuptools ];

    pythonImportsCheck = [ "kthread" ];

    nativeCheckInputs = with pypkgs; [ pytestCheckHook ];

    meta = {
      description = "Killable threads in Python";
      license = lib.licenses.mit;
    };
  };

  matchering =  pypkgs.buildPythonPackage rec {
    pname = "matchering";
    version = "2.0.6";
    pyproject = true;

    src = fetchFromGitHub {
      owner = "sergree";
      repo = "matchering";
      rev = "refs/tags/${version}";
      hash = "sha256-9oSIzQ1GNdj76hJy4U1yPkS6dgdkhEvZBko6eYZMvYo=";
    };

    build-system = [ pypkgs.setuptools ];

    dependencies = with pypkgs; [
      numpy
      scipy
      soundfile
      resampy
      statsmodels
    ];

    pythonImportsCheck = [ "matchering" ];

    doCheck = false;

    meta = {
      description = "Open Source Audio Matching and Mastering";
      license = lib.licenses.gpl3Only;
    };
  };

  diffq = pypkgs.buildPythonPackage rec {
    pname = "diffq";
    version = "0.2.4";
    pyproject = true;

    src = fetchFromGitHub {
      owner = "facebookresearch";
      repo = "diffq";
      rev = "refs/tags/v${version}";
      hash = "sha256-dW+l3T61v1QLKQpAsXi5zX5OhVHsg18ZhRfxPoTmhx4=";
    };

    build-system = [ pypkgs.setuptools pypkgs.cython ];

    dependencies = with pypkgs; [
      numpy
      torch
    ];

    pythonImportsCheck = [ "diffq" ];

    doCheck = false;

    meta = {
      description = "Differentiable quantization using pseudo quantization noise";
      license = lib.licenses.cc-by-nc-nd-40;
    };
  };

  onnx2pytorch = pypkgs.buildPythonPackage rec {
    pname = "onnx2pytorch";
    version = "0.4.1";
    pyproject = true;

    src = fetchFromGitHub {
      owner = "Talmaj";
      repo = "onnx2pytorch";
      rev = "refs/tags/v${version}";
      hash = "sha256-rEoFh96/yAmfGKJ/7pz4YT3pgee+CrpZcbt5Yl/IlbU=";
    };

    build-system = [ pypkgs.setuptools ];

    dependencies = with pypkgs; [
      torch
      onnx
      onnxruntime
      torchvision
    ];

    pythonImportsCheck = [ "onnx2pytorch" ];

    pythonRelaxDeps = [ "torchvision" ];

    nativeCheckInputs = [ pypkgs.pytestCheckHook ];

    disabledTests = [
      "test_loop_sum" # module 'numpy' has no attribute 'bool'
      "test_single_layer_lstm"
      # NotImplementedError
      "test_instancenorm"
      "test_instancenorm_lazy"
    ];

    meta = {
      description = "Transform ONNX model to PyTorch representation";
      license = lib.licenses.asl20;
    };
  };

  contextlib2' = pypkgs.buildPythonPackage {
    pname = "contextlib2";
    version = "21.6.0-unstable-2024-07-25";
    pyproject = true;

    src = fetchFromGitHub {
      owner = "jazzband";
      repo = "contextlib2";
      rev = "8fe4d73971ab4d8fc1997fe9f29af3f4d6f01c28";
      hash = "sha256-zY8ZttahVTZsEcJxF6Z6tf70+3NNWQk/hwYXJgQOyJs=";
    };

    build-system = [ pypkgs.setuptools ];

    nativeCheckInputs = [ pypkgs.unittestCheckHook ];

    pythonImportsCheck = [ "contextlib2" ];

    meta = {
      description = "Backports and enhancements for the contextlib module";
      homepage = "https://contextlib2.readthedocs.org/";
      license = lib.licenses.psfl;
    };
  };

  ml-collections' = with pypkgs; ml-collections.overrideAttrs (_: {
    propagatedBuildInputs = [
      absl-py
      contextlib2'
      pyyaml
    ];
  });

  ultimate-vocal-remover = pypkgs.buildPythonApplication rec {
    pname = "ultimatevocalremover";
    version = "5.6.1";
    format = "wheel";

    src = fetchPypi {
      inherit pname version format;

      python = "py3";
      hash = "sha256-uhBarkBHlDpADnJpTOAgDYphmumhH/hzN+lA/+hpxP0=";
    };

    postInstall = ''
      libsrc=$out/${pypkgs.python.sitePackages}/ultimatevocalremover

      mkdir $libsrc/models/Demucs_Models/v3_v4_repo

      substituteInPlace $libsrc/UVR.py \
       --replace-fail \
         "os.chdir(BASE_PATH)" ""

      substituteInPlace $libsrc/UVR.py \
       --replace-fail \
         "ENSEMBLE_TEMP_PATH = os.path.join(BASE_PATH, 'ensemble_temps')" \
         "ENSEMBLE_TEMP_PATH = f'{os.getenv(\"HOME\")}/.local/uvr-ensemble_temps'"

      substituteInPlace $libsrc/UVR.py \
       --replace-fail \
         "SAMPLE_CLIP_PATH = os.path.join(BASE_PATH, 'temp_sample_clips')" \
         "SAMPLE_CLIP_PATH = f'{os.getenv(\"HOME\")}/.local/uvr-temp_sample_clips'"

      substituteInPlace $libsrc/gui_data/app_size_values.py \
       --replace-fail \
         "Image.ANTIALIAS" \
         "Image.LANCZOS"
    '';

    propagatedBuildInputs = with pypkgs; [
      altgraph
      audioread
      certifi
      cffi
      cryptography
      einops
      future
      julius
      kthread
      librosa
      llvmlite
      matchering
      ml-collections'
      natsort
      omegaconf
      opencv4
      pillow
      psutil
      pydub
      pyglet
      pyperclip
      # pyrubberband
      pytorch-lightning
      pyyaml
      resampy
      scipy
      # soundstretch
      torch
      urllib3
      wget
      samplerate
      screeninfo
      diffq
      playsound
      onnx
      onnxruntime
      # onnxruntime-gpu
      onnx2pytorch
      soundfile
      # Dora
      numpy
      tkinter
    ];

    meta = {
      description = "GUI for a Vocal Remover that uses Deep Neural Networks";
    };
  };

in ultimate-vocal-remover
) { }
```
