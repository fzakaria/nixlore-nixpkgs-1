From: "Keyhoh" <Keyhoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Thu, 16 Jan 2025 10:31:24 +0000
Message-ID: <359496.c2595150043@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#issuecomment-2595150043
X-GitHub-Login: Keyhoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx! The font appears to be installed correctly. 

write flake.nix like this.

```nix
{
  description = "NOTONOTO flake";

  inputs = {
    nixpkgs.url = "github:genga898/nixpkgs/notonoto-fix";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        devShell = pkgs.mkShell {
          nativeBuildInputs = [
            pkgs.bashInteractive
            pkgs.notonoto
          ];
        };
      }
    );
}
```

then run `nix flake develop -c fc-list | rg NOTONOTO`.
