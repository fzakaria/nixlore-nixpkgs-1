From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beammp-launcher: init at 2.4.0
Date: Fri, 27 Jun 2025 17:35:21 +0000
Message-ID: <413940.c3013889006@nixpkgs.nixlore.dev>
In-Reply-To: <413940@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940#issuecomment-3013889006
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does work as it is, but I'm suggesting these changes to clean it up a little bit. Just embedding it in a comment here instead of the Github PR review.

``` nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  boost,
  httplib,
  openssl,
  nlohmann_json,
  curl,
  makeDesktopItem,
  copyDesktopItems,
  installShellFiles,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "beammp-launcher";
  version = "2.4.0";

  src = fetchFromGitHub {
    owner = "BeamMP";
    repo = "BeamMP-Launcher";
    tag = "v${finalAttrs.version}";
    hash = "sha256-aAQmgK03a3BY4YWuDyTmJzcePchD74SXfbkHwnaOYW8=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    copyDesktopItems
    installShellFiles
  ];

  buildInputs = [
    boost
    httplib
    openssl
    nlohmann_json
    curl
  ];

  desktopItems = [
    (makeDesktopItem {
      name = finalAttrs.pname;
      exec = finalAttrs.meta.mainProgram;
      desktopName = finalAttrs.meta.mainProgram;
      comment = finalAttrs.meta.description;
      categories = [ "Game" ];
      terminal = true;
    })
  ];

  installPhase = ''
    runHook preInstall

    installBin BeamMP-Launcher

    runHook postInstall
  '';

  meta = {
    description = "Launcher for the BeamMP mod for BeamNG.drive";
    homepage = "https://github.com/BeamMP/BeamMP-Launcher";
    mainProgram = "BeamMP-Launcher";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ invertedEcho ];
    platforms = lib.platforms.linux;
  };
})
```
I _think_ it's not recommended to refer to `finalAttrs.pname`, etc. like this for the desktop file, but I think it looks good and works as expected.

I don't have BeamNG installed or setup right now, so I can't test actual functionality.
