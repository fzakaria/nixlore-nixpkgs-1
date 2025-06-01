From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pythonPackages.unsloth
Date: Sun, 01 Jun 2025 01:15:22 +0000
Message-ID: <388729.c2926240956@nixpkgs.nixlore.dev>
In-Reply-To: <388729@nixpkgs.nixlore.dev>
References: <388729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388729#issuecomment-2926240956
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm trying to make use of your work, and I'm commenting here in hopes it can help others on their way to use it too. When I try to build it with cuda support, my system runs out of memory. Have you ever run into this, and if so, how did you get it to work? Cuda seems to be required, since I get `NotImplementedError: Unsloth: No NVIDIA GPU found? Unsloth currently only supports GPUs!` when I run it without cuda.

I noticed that it fails while trying to build one of the dependencies, `python3.12-flax-0.10.6`. I'm trying to figure out how to get a cached version with cuda enabled. I'm looking into using cachix for cuda-maintainers (but I can't confirm if that's enabled properly).

Here is an example flake, to run with `nix develop .`:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs = { self, nixpkgs, ... }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        config = {
          allowUnfree = true;
          cudaSupport = true;
        };
      };
    in
    {
      packages.x86_64-linux = {
        # default = {};
      };

      devShells.x86_64-linux =
        {
          default = pkgs.mkShellNoCC {
            packages = [
              (pkgs.python3.withPackages
                (ps: with ps; [
                  unsloth
                ]))
            ];
          };
        };
    };
}
```

In my nixos configuration i have:
```nix
    nix = {
      settings = {
        substituters = [
          "https://nix-community.cachix.org"
          "https://cuda-maintainers.cachix.org"
        ];
        trusted-public-keys = [
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
        ];
      };
    };
```
