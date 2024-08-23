From: "camerondugan" <camerondugan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fastcompmgr
Date: Fri, 23 Aug 2024 21:33:02 +0000
Message-ID: <336772.c2307838361@nixpkgs.nixlore.dev>
In-Reply-To: <336772@nixpkgs.nixlore.dev>
References: <336772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336772#issuecomment-2307838361
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I was able to get it to build with this config, I'm a complete newbie so guidance is greatly appreciated.

fastcompmgr.nix
```nix
{ 
  stdenv,
  fetchFromGitHub,
  xorg,
  pkgs,
}:
stdenv.mkDerivation {
  pname = "fastcompmgr";
  version = "0.3";
  src = fetchFromGitHub {
    owner  = "tycho-kirchner";
    repo = "fastcompmgr";
    rev = "v0.3";
    sha256 = "sha256-UKX0gjhbbXSXfyw/NGA31vTOfgd4kdnxO7lIs+mkgFs=";
  };

  nativeBuildInputs = [ pkgs.pkg-config ];

  buildInputs = [ 
    xorg.libX11
    xorg.libXcomposite
    xorg.libXdamage
    xorg.libXfixes
    xorg.libXrender
  ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp fastcompmgr $out/bin
    runHook postInstall
  '';
}
```
and in my default.nix:
```nix
let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-unstable";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in
{
  fastcompmgr = pkgs.callPackage ./fastcompmgr.nix { };
}
```
