From: "yassineibr" <yassineibr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.3.7 -> 2.4.1; adopt orphaned package
Date: Tue, 05 Mar 2024 22:24:50 +0000
Message-ID: <292672.c1979739519@nixpkgs.nixlore.dev>
In-Reply-To: <292672@nixpkgs.nixlore.dev>
References: <292672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292672#issuecomment-1979739519
X-GitHub-Login: yassineibr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  # Override nixpkgs to use the latest set of node packages
  inputs.nixpkgs.url = "github:tylerjl/nixpkgs/vagrant-2-4";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem
    (system: let
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [(final: prev: {
          vagrant = prev.vagrant.overrideAttrs (old: {
            buildInputs = [prev.pkgs.openssl_legacy];
          });
        })];
      };
    in {
      devShells.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          vagrant
        ];
      };
    });
}
```
using this flake I solved the problem.
