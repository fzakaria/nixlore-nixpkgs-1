From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kines
Date: Wed, 27 Nov 2024 15:50:05 +0000
Message-ID: <359597.c2504220125@nixpkgs.nixlore.dev>
In-Reply-To: <359597@nixpkgs.nixlore.dev>
References: <359597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359597#issuecomment-2504220125
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# derivation.nix
{
  buildPythonPackage,
  fetchPypi,
  click,
  boto3,
  terminaltables
}:

buildPythonPackage rec {
  pname = "kines";
  version = "1.1.0";
  format = "setuptools";

  propagatedBuildInputs = [click boto3 terminaltables];

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-HwXt0IROAzzAPeuvJXYdXwBRXAXeY3EjcA2rkmfU9XA=";
  };
}
```

that builds (and runs) for me: `pkgs.python3Packages.callPackage ./derivation.nix { }`. Given the package hasn't had a commit in 4 years, I'd be wary of adding it to Nixpkgs, but I also don't know what the usual policy on that is.
