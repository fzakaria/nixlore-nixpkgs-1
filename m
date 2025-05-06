From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 06 May 2025 23:03:28 +0000
Message-ID: <361571.c2856419404@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2856419404
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slowly struggling to reproduce your issue, trying out `applyPatches`, got it mostly evaluating, but now I need to deal with the incompatibilities with my config and nixpkgs-unstable

```nix
  mercury =
    let
      system = "x86_64-linux";
      base = inputs.nixpkgs-unstable;
      patched = ((import base { inherit system; }).applyPatches {
        name = "nixpkgs-patched";
        src = base;
        patches = [
          (builtins.fetchurl {
            url = "https://github.com/NixOS/nixpkgs/pull/361571.patch";
            sha256 = "sha256:11rab4n8j5i60i4i5fprkjjzn2har60dvfqagra5rq89yip4nd53";
          })
        ];
      });
    in
    base.lib.nixosSystem {
      inherit system;
      specialArgs = inputs;
      pkgs = import patched { inherit system; };
      baseModules = import "${patched}/nixos/modules/module-list.nix";
      modules = [
        ./mercury
      ];
    };
```
