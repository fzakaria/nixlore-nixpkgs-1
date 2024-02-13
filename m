From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr-blog: init at 1.3.4
Date: Tue, 13 Feb 2024 20:30:32 +0000
Message-ID: <283280.c1942419603@nixpkgs.nixlore.dev>
In-Reply-To: <283280@nixpkgs.nixlore.dev>
References: <283280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283280#issuecomment-1942419603
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! I've found that nixpkgs has packaged [rtl-sdr-osmocom](https://github.com/NixOS/nixpkgs/blob/47509f9ee48d4aae70b762770f1584946f2ee8b2/pkgs/by-name/rt/rtl-sdr-osmocom/package.nix), which has support for the Blog v4! That one also works when I override it, for example like this:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: {
      devShells.default =
        let
          pkgs = (nixpkgs.legacyPackages.${system}.extend
            (final: prev: {
              rtl-sdr = prev.rtl-sdr-osmocom;
            })
          );
        in
        pkgs.mkShell {
          nativeBuildInputs = [
            pkgs.gqrx
          ];
        };
    });
}
```

I think packages like rtl_433 or gqrx should probably depend on that one, instead of the 4-year-old rtl-sdr 0.8.0...
