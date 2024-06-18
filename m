From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 18 Jun 2024 23:15:49 +0000
Message-ID: <299309.c2177238167@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2177238167
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 for patching PRs into my config, I've got this in my `flake.nix` (switched back to my old PR for now):

```nix
  outputs = { self, ... }@inputs
  : let
    nixpkgs = import ./patched-nixpkgs.nix self inputs.nixpkgs "x86_64-linux" [
      ## authelia 4.38
      # ## TODO https://github.com/NixOS/nixpkgs/pull/299309
      { url = "https://github.com/NixOS/nixpkgs/pull/317164.patch";
        hash = "sha256-x7ba8hYxvAfmUln5KSZDcp2AQ4BzL77yccIAR8Pu0sk="; }
      # ## authelia openapi
      # { url = "https://github.com/NixOS/nixpkgs/pull/320645.patch";
      #   hash = "sha256-dmQIdd7EdyRbiZ41DJZrZ/d/2A5wtAkaocHQu1zIuWM="; }
    ];
   in ....
```

where `patched-nixpkgs.nix` is

```nix
## https://discourse.nixos.org/t/proper-way-of-applying-patch-to-system-managed-via-flake/21073/26
self: nixpkgs: system: fetchpatchDescriptors: let

  pkgs-boot = import nixpkgs { inherit system; };

  patches = map
    (dsc: pkgs-boot.fetchpatch dsc)
    fetchpatchDescriptors;

  nixpkgs-patched =
    pkgs-boot.applyPatches {
      name = "nixpkgs-patched";
      src = nixpkgs;
      inherit patches;
    };

in ((import "${nixpkgs-patched}/flake.nix").outputs { inherit self; })
   // {
     sourceInfo.outPath = nixpkgs-patched;
   }
```
