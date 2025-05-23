From: "guilledk" <guilledk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: `enableDebug` optional argument to CPython to enable `"--with-pydebug"` during build
Date: Fri, 23 May 2025 01:06:25 +0000
Message-ID: <409943.c2902983729@nixpkgs.nixlore.dev>
In-Reply-To: <409943@nixpkgs.nixlore.dev>
References: <409943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409943#issuecomment-2902983729
X-GitHub-Login: guilledk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rolled back branch to only have the `enableDebug` argument addition and tested with this `default.nix`:
```nix
# meant to be used with this nixpkgs fork+branch:
# https://github.com/guilledk/nixpkgs/tree/cpython-debug
{ pkgs ? import <nixpkgs> {} }:

let
  pythonDebug = pkgs.python310.override {
    enableDebug = true;
  };
  nativeBuildInputs = with pkgs; [
    psmisc
    openssl
    pkg-config
    stdenv.cc.cc.lib
    uv
    pythonDebug
  ];
in

pkgs.mkShell {
  inherit nativeBuildInputs;

  UV_PYTHON = "${pythonDebug}/bin/python3";
  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath nativeBuildInputs;
  TMPDIR = "/tmp";
}
```
