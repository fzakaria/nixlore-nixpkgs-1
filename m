From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to avoid dependency loop?
Date: Sat, 30 Mar 2024 08:37:32 +0000
Message-ID: <300194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300194
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two python packages that depend on each other
when building them I get error: infinite recursion encountered
```Nix
{buildPythonPackage

, pythonOlder

, setuptools

, package2
}:

buildPythonPackage {
  pname = "package1";
  version = "0.0.0";
  pyproject = true;

  disabled = pythonOlder "3.7";

  src = {};

  build-system = [
    setuptools
  ];

  dependencies = [
    package2
  ];
}
```
```Nix
{buildPythonPackage

, pythonOlder

, setuptools

, package1
}:

buildPythonPackage {
  pname = "package2";
  version = "0.0.0";
  pyproject = true;

  disabled = pythonOlder "3.7";

  src = {};

  build-system = [
    setuptools
  ];

  dependencies = [
    package1
  ];
}
```
https://discourse.nixos.org/t/how-to-avoid-dependency-loops/42399

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300194
