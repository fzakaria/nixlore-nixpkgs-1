From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [Backport release-23.11] cuda-modules
Date: Thu, 07 Mar 2024 17:46:57 +0000
Message-ID: <272784.c1984108624@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784#issuecomment-1984108624
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IlyaNiklyaev I wonder, do you actually "patch" anything, or is it enough to use overlays? E.g.

```nix
inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
inptus.nixpkgs-unstable.url = "...";
outputs = { nixpkgs, nixpkgs-unstable, ... }: {
  packages.x86_64-linux = let pkgs = import nixpkgs { ...; overlays = [(final: prev: {
    cudaPackages = final.callPackage "${nixpkgs-unstable}/pkgs/top-level/cuda-packages.nix" { };
    cudaPackages_XX_Y = ...;
    # ...
  })];
};
```

...might suffice to use the current cudaPackages expressions with the older nixpkgs release
