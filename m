From: "kacperwyczawski" <kacperwyczawski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rembg
Date: Mon, 13 May 2024 15:26:26 +0000
Message-ID: <308329.c2107995401@nixpkgs.nixlore.dev>
In-Reply-To: <308329@nixpkgs.nixlore.dev>
References: <308329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308329#issuecomment-2107995401
X-GitHub-Login: kacperwyczawski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to implement it, but got stuck on an error related to `opencv-python-headless`. Here is what I've written:
```nix
{
  python3Packages,
  fetchFromGitHub,
}:

with python3Packages;
buildPythonApplication {
  pname = "rembg";
  version = "v2.0.56";

  propagatedBuildInputs = [
    jsonschema
    numpy
    onnxruntime
    opencv4 # <-- problematic dependency
    pillow
    pooch
    pymatting
    scikit-image
    scipy
    tqdm
    pip
  ];

  src = fetchFromGitHub {
    owner = "danielgatis";
    repo = "rembg";
    rev = "v2.0.56";    
    sha256 = "19s9qqq5jbj6qds62iv3b2c9nslmyh2i8rl6pi74r8glzcd7vk8x";
  };
}
```
Edit: seems like this is related to https://github.com/NixOS/nixpkgs/issues/157397
