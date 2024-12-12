From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fastexcel for Python
Date: Thu, 12 Dec 2024 13:39:33 +0000
Message-ID: <364552.c2538970043@nixpkgs.nixlore.dev>
In-Reply-To: <364552@nixpkgs.nixlore.dev>
References: <364552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364552#issuecomment-2538970043
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's working example for me:
```nix
fastexcel = python.pkgs.buildPythonPackage rec {
  pname = "fastexcel";
  version = "v0.12.0";
  src = pkgs.fetchFromGitHub {
    owner = "ToucanToco";
    repo = "fastexcel";
    rev = version;
    hash = "sha256-HL3KQ/jSQ/+zMz033eFLfN1Hyq3+FXB2QSYhUyHdFUs=";
  };
  cargoDeps = pkgs.rustPlatform.fetchCargoTarball {
    inherit src;
    name = "${pname}-${version}";
    hash = "sha256-MlqOQXVCK7IthS/3FOI7fdn0YNPIkwCbDGXsLZCuE8k=";
  };
  format = "pyproject";
  nativeBuildInputs = with pkgs.rustPlatform; [ cargoSetupHook maturinBuildHook ];
  propagatedBuildInputs = with python.pkgs; [ pyarrow ];
};
```
