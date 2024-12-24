From: "henryrgithub" <henryrgithub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Tue, 24 Dec 2024 19:36:51 +0000
Message-ID: <367695.c2561366545@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2561366545
X-GitHub-Login: henryrgithub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble getting this to build. I get

Failed Tests (2):
  MLIR :: Dialect/SPIRV/IR/availability.mlir
  MLIR :: Dialect/SPIRV/IR/target-env.mlir

during the triton-llvm-19.1.0-rc1 test phase. RX6800XT. X86_64-linux on nixos. No overlays or config or anything, just trying to create a devshell with python312Packages.torch. I can post a (nearly) minimum reproducible flake:

```
{
  description = "Rocm 6 py312 torch";

  inputs.nixpkgs.url = "github:LunNova/nixpkgs/rocm-update";

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" ];
      forEachSupportedSystem = f: nixpkgs.lib.genAttrs supportedSystems (system: f {
        pkgs = import nixpkgs {
          inherit system;
        };
      });
    in
    {
      devShells = forEachSupportedSystem ({ pkgs }: {
        default =
        let
          pythonPackages = pkgs.python312Packages;
        in
        pkgs.mkShell {
          venvDir = ".venv";
          packages = with pkgs; [
          ] ++
          (with pythonPackages; [
            torch
          ])
          ;
        };
      });
    };
}
```
