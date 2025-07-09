From: "aleloi" <aleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_compute: Could not find required target platform directory
Date: Wed, 09 Jul 2025 16:44:33 +0000
Message-ID: <423609.c3053328236@nixpkgs.nixlore.dev>
In-Reply-To: <423609@nixpkgs.nixlore.dev>
References: <423609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423609#issuecomment-3053328236
X-GitHub-Login: aleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got ncu-ui to profile. Here is what I did:

overlays/nsight_compute_symlinks.nix:
```nix
self: super:
{
  cudaPackages = super.cudaPackages // {
    nsight_compute = super.cudaPackages.nsight_compute.overrideAttrs (old: {
      postInstall = old.postInstall + ''
        ln -s $out/bin/target/linux-desktop-glibc_2_11_3-x64 \
          $out/bin/target/linux-desktop-glibc_2_11_3-x86
        ln -s $out/sections $out/bin/sections
      '';

      meta.description = "";
    });
  };
}
```

flake.nix:
```nix
{
  inputs = {
    nixpkgs.url  = "github:NixOS/nixpkgs/nixos-25.05";
  };

  outputs = {self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      myOverlays = [
        (import ./overlays/nsight_compute_symlinks.nix)
      ];
      pkgs = import nixpkgs {
        inherit system;
        overlays = myOverlays;
      };
  in
    {
      devShell.x86_64-linux = pkgs.mkShell {
        nativeBuildInputs = [
          pkgs.cudaPackages.nsight_compute
        ];
      };
    };
}
```

/etc/modprobe.d/nsight.conf:
```conf
options nvidia NVreg_RestrictProfilingToAdminUsers=0
```

then `NIXPKGS_ALLOW_UNFREE=1 nix develop --impure`, then `ncu-ui`.

I'd like to upstream it, but `ln -s $out/bin/target/linux-desktop-glibc_2_11_3-x64 $out/bin/target/linux-desktop-glibc_2_11_3-x86` is not portable. No idea what it should be in general. ncu-ui will not profile without it. `ln -s $out/sections $out/bin/sections` seems safe though. Don't know what a proper fix would be.
