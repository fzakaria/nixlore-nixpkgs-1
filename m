From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build Failure: `biopython`
Date: Wed, 28 Feb 2024 18:43:20 +0000
Message-ID: <292138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292138
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Minimal flake to reproduce the issue:

`flake.nix`:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    forAllSystems = nixpkgs.lib.genAttrs [
      "aarch64-linux"
      "aarch64-darwin"
      "x86_64-darwin"
      "x86_64-linux"
    ];
    mkPkgs = system:
      import nixpkgs {
        inherit system;
        overlays = [
          # Uncomment this overlay and the issue will be fixed
          # (final: prev: {
          #   python3 = prev.python3.override {
          #     packageOverrides = pyfinal: pyprev: {
          #       biopython = pyprev.biopython.overrideAttrs (_: {
          #         doInstallCheck = false;
          #       });
          #     };
          #   };
          # })
        ];
      };
  in {
    # Development environment
    # Acessible through `nix develop`
    devShells = forAllSystems (system: let
      pkgs = mkPkgs system;
    in {
      default = pkgs.mkShell {
        nativeBuildInputs = [(pkgs.python3.withPackages (ps: [ps.biopython]))];
      };
    });
  };
}
```

`flake.lock`:

```nix
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1708976803,
        "narHash": "sha256-yvRygcySjjSvj5JTaCdo7lPqJ/2mBV2XQ94Oaq/14qw=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "548a86b335d7ecd8b57ec617781f5e652ab0c38e",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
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

### Build log

[fail.log](https://github.com/NixOS/nixpkgs/files/14438672/fail.log)

### Additional context

Disabling install checks using `doInstallCheck = false` fixes the issue. If you uncomment the commented overlay in the minimal flake I provided, the build will succeed and the package will work properly.

### Notify maintainers

@luispedro 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 24.05 (Uakari), 24.05.20240125.ae5c332`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/9s5qs4hni9fj88x79iw6im7amv7ghb76-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292138
