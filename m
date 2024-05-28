From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cmake-lint
Date: Tue, 28 May 2024 00:32:23 +0000
Message-ID: <315133.c2134172241@nixpkgs.nixlore.dev>
In-Reply-To: <315133@nixpkgs.nixlore.dev>
References: <315133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315133#issuecomment-2134172241
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can use the following:
```nix
# pkgs/by-name/cm/cmake-lint/package.nix
{ lib, fetchFromGitHub, python3, testers, cmake-lint }:

python3.pkgs.buildPythonApplication rec {
  pname = "cmake-lint";
  version = "1.4.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "cmake-lint";
    repo = "cmake-lint";
    rev = version;
    hash = "sha256-/OuWwerBlJynEibaYo+jkLpHt4x9GZrqMRJNxgrDBlM=";
  };

  nativeBuildInputs = [
    python3.pkgs.setuptools
  ];

  pythonImportsCheck = [ "cmakelint" ];

  nativeCheckInputs = [
    python3.pkgs.pytest-cov
    python3.pkgs.pytestCheckHook
  ];

  passthru.tests = {
    version = testers.testVersion {
      package = cmake-lint;
    };
  };

  meta = {
    description = "Static code checker for CMake files";
    homepage = "https://github.com/cmake-lint/cmake-lint";
    changelog = "https://github.com/cmake-lint/cmake-lint/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.asl20;
    maintainers = [ ];
    mainProgram = "cmakelint";
  };
}
```
