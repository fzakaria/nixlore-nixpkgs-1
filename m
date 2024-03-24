From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim2Packages.nimble build fails: "git: not found"
Date: Sun, 24 Mar 2024 20:07:53 +0000
Message-ID: <264001.c2016928880@nixpkgs.nixlore.dev>
In-Reply-To: <264001@nixpkgs.nixlore.dev>
References: <264001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264001#issuecomment-2016928880
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed.  I ended up with something like:

```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
      };
    in rec
    {

      devShells.default = pkgs.mkShell {
        packages = [
          pkgs.nim
          pkgs.nimble
        ];
      };
    });
}
```
