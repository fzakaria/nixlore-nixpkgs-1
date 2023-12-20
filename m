From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Wed, 20 Dec 2023 01:28:22 +0000
Message-ID: <269042.c1863700233@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-1863700233
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also just now tried to get the same generated files with `swiftpm2nix` as you by making a fresh clone of Swift-MesonLSP and checking out `v3.1.3`, but I still get the diff I posted earlier.

To generate the files I ran `swift package resolve && swiftpm2nix` in the following dev-shell on an x86_64 system:
```nix
{
  inputs = {
    nixpkgs.url = "git+file:///path/to/nixpkgs/";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils, }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell.override { stdenv = pkgs.swift.stdenv; } {
          buildInputs = with pkgs;[
            swift
            swiftpm
            swiftpm2nix
            swiftPackages.Foundation
          ];
        };
      });
}
```
The local nixpkgs clone is checked out on the swift-mesonlsp-merge branch created as described above.

Not sure if this is the recommended way to do this, but this is the first way that I tried that worked, after digging around some about how to get `swift package` to work at all (without complaining about there being no `Foundation` module).
