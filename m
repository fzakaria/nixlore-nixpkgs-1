From: "Halbaroth" <Halbaroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Install dllcamlzip.so into the stublibs directory
Date: Thu, 08 May 2025 22:54:16 +0000
Message-ID: <405401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405401
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

camlzip installs `dllcamlzip.so` in `site-lib/zip` but dune expects to find it in `site-lib/stublibs`. It causes `dune utop` to crash: 
```
File "_none_", line 1:
Error: I/O error: dllcamlzip.so: No such file or directory
```

MRE:
- `flake.nix`:
```nix 
{
  description = "mre";

  inputs = {
    # nixpkgs.url = "github:Halbaroth/nixpkgs/camlzip-stublibs";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }@inputs:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        ocamlPackages = pkgs.ocamlPackages;
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with ocamlPackages; [
            findlib
            ocaml 
            dune_3 
            camlzip
            utop
          ];
      };
  });
}
```  
- `dune-project`
```
(lang dune 3.0)
```
- `dune`
```dune 
(library
 (name mre)
 (libraries camlzip))
```
The commands to reproduce the issue:
``` 
nix develop 
dune utop
```
After switching nixpkgs sources in the flake, it works as expected :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405401
base-commit: e1cc741037171cea7fd0a1f0e22517ebe5f24517
