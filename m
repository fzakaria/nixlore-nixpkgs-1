From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: IIViewer
Date: Sun, 01 Jun 2025 22:50:41 +0000
Message-ID: <412606.c2928050259@nixpkgs.nixlore.dev>
In-Reply-To: <412606@nixpkgs.nixlore.dev>
References: <412606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412606#issuecomment-2928050259
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrote this derivation in like 5 minutes, not really interested in maintaining it myself though

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  libsForQt5,
  openssl,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "iiviewer";
  version = "0.4.7";

  src = fetchFromGitHub {
    owner = "JonahZeng";
    repo = "IIViewer";
    tag = "v${finalAttrs.version}";
    hash = "sha256-LrHjvXL5MV3HOyOggklYAAmCKxONV5eqKIvOLvCGqDM=";
  };

  nativeBuildInputs = [
    cmake
    ninja
    libsForQt5.wrapQtAppsHook
  ];

  buildInputs = [
    openssl
    libsForQt5.qtbase
    libsForQt5.qttools
    libsForQt5.qtdatavis3d
  ];

  meta = {
    description = "Intermediate image viewer";
    homepage = "https://github.com/JonahZeng/IIViewer";
    license = with lib.licenses; [ gpl3Only ];
    maintainers = with lib.maintainers; [ ];
    mainProgram = "IIViewer";
  };
})
```
