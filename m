From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Wed, 19 Feb 2025 10:50:52 +0000
Message-ID: <379291.c2668274169@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2668274169
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error also happens outside of docker. I have a flake following `nixpkgs-unstable`, currently at commit 73cf49b8ad837ade2de76f87eb53fc85ed5d4680, and I'm not able to use `gsutil` anymore with it.

Currently I have created an overlay that overrides `pyopenssl` to be the one at commit 565478f8ae3fc99a3b6b645bce9b45e52fa60445 in my flake:

```nix
# Assuming the following input:
# pyOpensslPin.url = "github:nixos/nixpkgs/565478f8ae3fc99a3b6b645bce9b45e52fa60445";

pkgs = import nixpkgs {
  inherit system;
 
  overlays = [
    (final: prev: {
    # Pin pyopenssl to an older version to fix gsutil
      python3 = prev.python3.override {
        packageOverrides = self: super: {
          pyopenssl = inputs.pyOpensslPin.legacyPackages.${system}.python312Packages.pyopenssl;
        };
      };
    })
  ];
};
```

I'm unsure how to solve this at the Nixpkgs level, should we just revert the commit that upgraded `pyopenssl`?
