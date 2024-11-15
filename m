From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lilv`: `lilvmm.hpp` not including `lilv.h`
Date: Fri, 15 Nov 2024 20:05:37 +0000
Message-ID: <356061.c2479834735@nixpkgs.nixlore.dev>
In-Reply-To: <356061@nixpkgs.nixlore.dev>
References: <356061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356061#issuecomment-2479834735
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I somehow got it to work, I thought I'd tried it already but this `flake.nix` worked for me

```
{
  description = "i like snowflakes";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    devShells.${system} = {

      default = pkgs.mkShell {
        nativeBuildInputs = [
          pkgs.pkg-config
        ];

        buildInputs = [
          pkgs.gcc
          pkgs.lilv
          pkgs.lv2
        ];

        shellHook = ''
          export LD_LIBRARY_PATH="''\$LD_LIBRARY_PATH:${pkgs.lilv}/lib";
        '';
      };
    };
  };
}
```

I would've NEVER figured out the pkg-config thing by myself, so thanks for the help!

TBH there should be a more obvious way to indicate where to use pkg-config, or specific packages or libraries or wrappers and whatnot. I had to ask here and go into the Nix store to find the clues in order to get this to work properly.

Closing this, thanks again!
