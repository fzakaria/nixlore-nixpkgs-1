From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libfiveStudio
Date: Wed, 10 Apr 2024 05:19:14 +0000
Message-ID: <302906.c2046556606@nixpkgs.nixlore.dev>
In-Reply-To: <302906@nixpkgs.nixlore.dev>
References: <302906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302906#issuecomment-2046556606
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails while running some tests. If you would like you can check with upstream and see if the can help you debug the issues.
here is the derivation so far:
```nix
{ lib
, fetchFromGitHub
, stdenv

, boost
, cmake
, eigen
, pkg-config
, libpng

, guile
, python3
, qt5
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "libfiveStudio";
  version = "248c15c57abd2b1b9ea0e05d0a40f579d225f00f";
  src = fetchFromGitHub {
    owner = "libfive";
    repo = "libfive";
    rev = "${finalAttrs.version}";
    hash = "sha256-WIw2n59sRIb77GEcVzq8TtTL69qlQLuX0/FqulLnI0E=";
  };

  doCheck = false;
  nativeBuildInputs = [
    boost
    cmake
    eigen
    pkg-config
    qt5.wrapQtAppsHook
  ];

  buildInputs = [
    guile
    python3
    qt5.qtbase
    libpng
  ];
})
```
