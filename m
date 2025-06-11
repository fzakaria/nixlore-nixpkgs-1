From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: cs50 (python package)
Date: Wed, 11 Jun 2025 09:14:53 +0000
Message-ID: <410233.c2961860700@nixpkgs.nixlore.dev>
In-Reply-To: <410233@nixpkgs.nixlore.dev>
References: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2961860700
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi!

with the following setup in my local project, i want to be able to override the python passed to `./pyScript.nix` such that it already contains the local derivation `cs50` in it.

currently, i am having to pass both `python3Packages` and `cs50` separately to the inputs of `./pyScript.nix`.

i have tried reading the wiki.nixos.org's documentation, but unable to replicate the success.

can you help me in doing it 😃?


* definition of `cs50.nix` like follows:

    ```nix
    # cs50.nix
    {
      lib,
      python3Packages,
    }:
    python3Packages.buildPythonPackage rec {
      # ...
    ```

* and `flake.nix` as follows:

    ```nix
    # flake.nix
    # ...
      outputs = {self, nixpkgs}:
        let
          system = "x86_64-linux";
          pkgs = nixpkgs.legacyPackages.${system};
          my_cs50 = pkgs.callPackage ./cs50.nix {};
        in {
        packages.${system} = {
          default = pkgs.callPackage ./pyScript.nix {
            python3Packages = pkgs.python3Packages ++ my_cs50;
          };
        };
      };
    ```
