From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: cs50 (python package)
Date: Fri, 23 May 2025 17:30:42 +0000
Message-ID: <410233.c2905243013@nixpkgs.nixlore.dev>
In-Reply-To: <410233@nixpkgs.nixlore.dev>
References: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2905243013
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are the files with which i am able to successfully get this up & running on my system:

[]: https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-function
[]: https://nixos.org/manual/nixpkgs/stable/#python-library-packages-in-nixpkgs

* `cs50.nix`

    Details

    ```nix
    {
      lib,
      python3Packages,
     #buildPythonPackage,
      fetchPypi,
    
      # build-system
     #setuptools,
    
      # dependencies
     #flask,
     #sqlalchemy,
    
      # tests
    }:
    
    python3Packages.buildPythonPackage rec {
      pname = "cs50";
      version = "9.4.0";
      pyproject = true;
    
      src = fetchPypi {
        inherit pname version;
        hash = "sha256-1KGHbo+pVwA+vw2I6aha9s53USO/3tcUgMF+yPv8YSk=";
      };
    
      build-system = with python3Packages; [
        setuptools
       # setuptools-scm
      ];
    
      doCheck = false;
    
    #  pythonImportsCheck = [
    #    "cs50.get_int"
    #    "cs50.get_string"
    #  ];
    
      dependencies = with python3Packages; [
        flask
        sqlalchemy
        sqlparse
        termcolor
      ];
    
      meta = {
        changelog = "";
        description = "CS50 library for Python";
        # homepage = "https://github.com/cs50/python-cs50";
        homepage = "github:cs50/python-cs50";
        licence = lib.licences.gpl-v3;
      };
    }
    ```
* `flake.nix`

    Details

    ```nix
    {
      description = "CS50 Courses with nix";
    
      inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    
      outputs = {self, nixpkgs}:
        let
          system = "x86_64-linux";
          pkgs = nixpkgs.legacyPackages.${system};
          my_cs50 = pkgs.callPackage ./cs50.nix {};
          python = pkgs.python3.override {
            inherit my_cs50;
            self = python;
          };
    
        in {
    
        packages.${system} = {
          default = pkgs.callPackage ./pyScript.nix {
            # callPackage automatically passes required pkgs.*
            cs50 = my_cs50;
          };
    
          # Just for explicit check in 'nix flake show'
          cs50 = my_cs50;
        };
      };
    }
    ```
