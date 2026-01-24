From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: melonDS: fails to resolve audio backends when launched on NixOS due to missing `pipewire-0.3` symbols
Date: Sat, 24 Jan 2026 23:37:56 +0000
Message-ID: <409850.c3795701197@nixpkgs.nixlore.dev>
In-Reply-To: <409850@nixpkgs.nixlore.dev>
References: <409850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409850#issuecomment-3795701197
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other QT package mainainers, this fixed it for my package (obsbot camera control):
```nix
{ lib
, stdenv
, makeWrapper
, ...
}:

stdenv.mkDerivation rec {
  pname = "obsbot-camera-control";
  version = "1.1.2";

  src = ...;

  nativeBuildInputs = [
    makeWrapper
  ];

  buildInputs = ...;
  cmakeFlags = ...;

  qtWrapperArgs = [
    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pipewire ]}"
  ];

  installPhase = ...;

  meta = ...;
  };
}
```
In summary, add `makeWrapper` to the nativeBuildInputs and add `qtWrapperArgs = ["--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pipewire ]}"];`.

Thanks to https://github.com/NixOS/nixpkgs/issues/432137#issuecomment-3502613506 for the hint.
