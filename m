From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FreeCAD for Darwin
Date: Fri, 29 Aug 2025 18:29:05 +0000
Message-ID: <347947.c3237864818@nixpkgs.nixlore.dev>
In-Reply-To: <347947@nixpkgs.nixlore.dev>
References: <347947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347947#issuecomment-3237864818
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm using this instead in my home-manager
```nix
{ pkgs, ... }:
let
  freecad = pkgs.stdenv.mkDerivation rec {
    pname = "freecad";
    version = "1.0.2";

    src = pkgs.fetchurl {
      url = "https://github.com/FreeCAD/FreeCAD/releases/download/${version}/FreeCAD_${version}-conda-macOS-arm64-py311.dmg";
      sha256 = "L94W2jVrYs/OZWzRLv+qefl/LyinHxUg3ZD6u4j50/0=";
    };

    nativeBuildInputs = [ pkgs.undmg ];

    sourceRoot = ".";

    installPhase = ''
      set -e
      runHook preInstall
      mkdir -p $out/Applications
      mv "FreeCAD.app" $out/Applications/
      runHook postInstall
    '';
  };
in
{
  home.packages = [ freecad ];
}

```
