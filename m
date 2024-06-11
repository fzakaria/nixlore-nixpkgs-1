From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Python3Packages.rapidocr_onnxruntime
Date: Tue, 11 Jun 2024 12:25:57 +0000
Message-ID: <317065.c2160632127@nixpkgs.nixlore.dev>
In-Reply-To: <317065@nixpkgs.nixlore.dev>
References: <317065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317065#issuecomment-2160632127
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried packaging this and while it does build, but for some reason it fails to run, complaining that it couldn't find the `rapidocr_onnxruntime` module.

```nix
{
  lib,
  python3,
  fetchFromGitHub,
}:
let
  version = "1.3.22";

  src = fetchFromGitHub {
    owner = "RapidAI";
    repo = "RapidOCR";
    rev = "v${version}";
    hash = "sha256-8h4DFhnI9imr+bYQZdlrl8UKUdpwnGK+SGxLXSMmcag=";
  };
in
python3.pkgs.buildPythonApplication {
  pname = "rapidocr-onnxruntime";
  inherit version src;
  pyproject = true;

  build-system = with python3.pkgs; [ setuptools ];

  dependencies = with python3.pkgs; [
    pyclipper
    opencv4
    numpy
    six
    shapely
    pyyaml
    pillow
    onnxruntime
  ];

  sourceRoot = "${src.name}/python";
  patches = [ ./setup-py-patch.patch ];

  postPatch = ''
    substituteInPlace requirements_ort.txt --replace-fail "opencv_python" "opencv"
    mv setup_onnxruntime.py setup.py
  '';

  meta = {
    description = "Cross platform OCR Library based on OnnxRuntime";
    homepage = "https://github.com/RapidAI/RapidOCR";
    license = with lib.licenses; [ asl20 ];
    maintainers = with lib.maintainers; [ pluiedev ];
  };
}
```
