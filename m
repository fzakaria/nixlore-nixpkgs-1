From: "pingponghero12" <pingponghero12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: yls
Date: Sat, 15 Feb 2025 18:26:38 +0000
Message-ID: <381533.c2661036223@nixpkgs.nixlore.dev>
In-Reply-To: <381533@nixpkgs.nixlore.dev>
References: <381533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381533#issuecomment-2661036223
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I tried, but got skill issue. For `yls` another pip package is needed, thatis `yari-py`. It is not in nixpkgs. I tried to add it, it kinda builds but I can't make it to work to import in python. The `package.nix` for yari-py:
```nix
{
  lib,
  python3,
  fetchPypi,
}:

python3.pkgs.buildPythonPackage rec {
  pname = "yari-py";
  version = "0.2.1";
  format = "wheel";

  src = python3.pkgs.fetchPypi {
    pname = "yari_py";
    inherit version;
    dist = "cp312";
    python = "cp312";
    abi = "cp312";
    platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
    format = "wheel";
    hash = "sha256-Tki07PJDz3scK4XLO5AirIAkRkOLLmFh90yLqOmQYTc=";
  };

  propagatedBuildInputs = with python3.pkgs; [
    yaramod
  ];

  meta = with lib; {
    description = "Python bindings for YARI."
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
```

This should be need for `yls`. The `package.nix` for yls, should be:
```nix
{
  lib,
  python3,
  fetchFromGitHub,
}:

python3.pkgs.buildPythonPackage rec {
  pname = "yls";
  version = "1.4.3";
  format = "pyproject";

  src = fetchFromGitHub {
    owner = "avast";
    repo = pname;
    rev = "refs/tags/v1.4.3";
    hash = "sha256-o7hFDhKY1K3KnFLt6FejYSZ7LPTfo+/7OmFWRDQ4IT8=";
  };

  nativeBuildInputs = with python3.pkgs; [
    poetry-core
  ];

  propagatedBuildInputs = with python3.pkgs; [
    pygls
    yaramod
    pluggy
  ];

  pythonImportsCheck = [ "yls" ];

  meta = with lib; {
    description = "YARA Language Server";
    homepage = "https://github.com/avast/yls";
    license = licenses.mit;
    mainProgram = "yls";
  };
}
```
The `yari-py` is needed, it is requirement in `pyproject.toml` and build fails because it lacks it.

If anyone would be kind enough to help me with this, or just finish it, thanks a lot.
