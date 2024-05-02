From: "Chwiggy" <Chwiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Thu, 02 May 2024 14:36:08 +0000
Message-ID: <302137.c2090654285@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2090654285
X-GitHub-Login: Chwiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have much time yesterday, but today, I tried to isolate the problem a bit more than last time.

With `nix build github:nixos/nixpkgs/nixos-unstable#gdal`
OR 
with flake:
```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: {
    packages.x86_64-linux.gdal = nixpkgs.legacyPackages.x86_64-linux.gdal;

    packages.x86_64-linux.default = self.packages.x86_64-linux.gdal;
  };
}
```
and wiith flake.lock:
```nix
# flake.lock
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1714253743,
        "narHash": "sha256-mdTQw2XlariysyScCv2tTE45QSU9v/ezLcHJ22f0Nxc=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "58a1abdbae3217ca6b702f03d3b35125d88a2994",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
Any attempt to build gdal results in several failed pytests in the test phase:
The [nix log can be found here](https://gist.github.com/Chwiggy/e18dcb59ae47b78c3edbcd965d09d6ac)

System Metadata from `nix-info -m`:
```shell
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240423.572af61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/m5i890m2g4pnyflpn48d1dpzzmwp5q4p-source`
```
