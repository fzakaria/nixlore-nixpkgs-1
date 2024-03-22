From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pywalfox-native: `pywalfox install` fails
Date: Fri, 22 Mar 2024 15:24:39 +0000
Message-ID: <281377.c2015337775@nixpkgs.nixlore.dev>
In-Reply-To: <281377@nixpkgs.nixlore.dev>
References: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377#issuecomment-2015337775
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tsandrini 

There's a branch on the pywalfox repo that works flawlessly on nixOS
read more: https://github.com/Frewacom/pywalfox/issues/68

I have the following snippet that builds the python package
```nix
# didn't fetchPypi because the nixOS patched version (2.8.0) is only on PyPI-testing
let pywalfox = buildPythonPackage {
  pname = "pywalfox";
  version = "2.8.0rc1";

  src = fetchFromGitHub {
    owner = "Frewacom";
    repo = "pywalfox-native";
    rev = "7ecbbb193e6a7dab424bf3128adfa7e2d0fa6ff9";
    hash = "sha256-i1DgdYmNVvG+mZiFiBmVHsQnFvfDFOFTGf0GEy81lpE=";
  };
};
```
