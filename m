From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: velociraptor
Date: Fri, 12 Apr 2024 16:42:50 +0000
Message-ID: <303185.c2052106013@nixpkgs.nixlore.dev>
In-Reply-To: <303185@nixpkgs.nixlore.dev>
References: <303185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303185#issuecomment-2052106013
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @felbinger. here is the derivation so far:
``` nix
{ lib
, buildGoModule
, buildNpmPackage
, fetchFromGitHub
, makeWrapper
}:

let
  pname = "velociraptor";
  version = "0.7.1";

  src = fetchFromGitHub {
    repo = "velociraptor";
    owner = "Velocidex";
    rev = "refs/tags/v${version}";
    hash = "sha256-NjWhfSTW1Uh9hSCXHEBLTIY/uUG4d3k/aWzjJpg1tas=";
  };

  gui = buildNpmPackage {
    inherit pname version;
    src = "${src}/gui/velociraptor";
    npmDepsHash = "sha256-7WFnv++pjpqLxMpFUAG5PZ75htTbyw28Re0JbmOl+1U=";

    buildPhase = ''
      runHook preBuild
        npm install
        make build
      runHook postBuild
    '';
    installPhase = ''
    runHook preInstall
      mkdir $out
      mv build $out
    runHook postInstall
    '';
  };
in

buildGoModule rec {
  inherit src pname version gui;

  vendorHash = "sha256-P0X5fHs4HsJCj7vOWZVkiyEuWz9p3lQoWyPPuQRrrBY=";

  preBuild = ''
    cp -r ${gui}/build gui/velociraptor
  '';

  nativeBuildInputs = [
    makeWrapper
  ];

  meta = with lib;{

  };
}

```
when building the package I get the following errors:
![image](https://github.com/NixOS/nixpkgs/assets/88513682/9ef3c448-3224-49d4-a91f-68533b5e23e0)
If you are more familiar with GO you might find a solution because cloning the upstream repo and building it manually results in no errors.
Thx
