From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk-flutter 1.3.2
Date: Sat, 23 Nov 2024 11:46:53 +0000
Message-ID: <356734.c2495452058@nixpkgs.nixlore.dev>
In-Reply-To: <356734@nixpkgs.nixlore.dev>
References: <356734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356734#issuecomment-2495452058
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or patch it to get it early (in my flake top level ``let.. in``)
```nix
      patches = [
        {
          meta.description = "rustdesk-flutter: fix build #356450";
          url = "https://github.com/NixOS/nixpkgs/pull/356450/commits/b932f695ed895e02c8687a2bafaa215332bcae30.patch";
          sha256 = "2NIivzZ7/EKnyCJwNApoKbBMnvUwa2GBQB1GwJW8msY=";
        }
      ];

      pkgs = inputs.nixpkgs.legacyPackages.${system};
      nixpkgs = pkgs.applyPatches {
        name = "nixpkgs-patched";
        src = inputs.nixpkgs;
        patches = map pkgs.fetchpatch patches;
      };
      # Only needed if you want to override the input for your entire nixosConfiguration, otherwise you can just use ``pkgs`` in a nixos module directly
      nixosSystem = import (nixpkgs + "/nixos/lib/eval-config.nix");
```
