From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python-pymssql
Date: Wed, 11 Sep 2024 14:18:20 +0000
Message-ID: <341194.c2343809591@nixpkgs.nixlore.dev>
In-Reply-To: <341194@nixpkgs.nixlore.dev>
References: <341194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341194#issuecomment-2343809591
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a starting point, here's a snippet from a `shell.nix` I've just tested is capable of at least one minimal database connection and query:
```nix
let
  pkgs = import <nixpkgs> {};
  python = pkgs.python3.override {
    self = python;
    packageOverrides = pyfinal: pyprev: {
      pymssql = pyfinal.callPackage pymssql {};
    };
  };
  pymssql = {
    lib,
    buildPythonPackage,
    fetchPypi,
    cython,
    setuptools,
    setuptools-scm,
    toml,
    tomli,
    freetds,
    libkrb5,
    openssl,
  }: buildPythonPackage rec {
    pname = "pymssql";
    version = "2.3.1";
    src = fetchPypi {
      inherit pname version;
      hash = "sha256-3e4VxMGT4UyS/izXIMqb4duh4PQXgkA4C49fbwDaBMY=";
    };
    pyproject = true;
    buildInputs = [freetds libkrb5 openssl];
    dependencies = [cython toml tomli];
    build-system = [
      setuptools
      setuptools-scm
    ];
  };
in pkgs.mkShell {
  packages = [(python.withPackages (p: [p.pymssql]))];
}
```
