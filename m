From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_orca-slicer_1.9.1_=E2=86=92_2.0?=
Date: Wed, 20 Mar 2024 16:40:30 +0000
Message-ID: <295351.c2010022370@nixpkgs.nixlore.dev>
In-Reply-To: <295351@nixpkgs.nixlore.dev>
References: <295351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295351#issuecomment-2010022370
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the "need" for the new version originates from stable slicer advertising a new release (2.0 beta) on startup - and the pretty neat new features in that beta release. (Scarf joint seams and Small area flow compensation work like a charm!)

In any case, at least a the beta is easily built using

```nix
{ lib, fetchFromGitHub, makeDesktopItem, bambu-studio }:

bambu-studio.overrideAttrs (finalAttrs: previousAttrs: {
  version = "2.0.0-beta";
  pname = "orca-slicer";

  # Don't inherit patches from bambu-studio
  patches = [
    ./0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
  ];

  src = fetchFromGitHub {
    owner = "SoftFever";
    repo = "OrcaSlicer";
    rev = "v${finalAttrs.version}";
    hash = "sha256-P9sN9gqUyGKA5DHGyPRyqkV+ZmQbRPto21zvLYHOz+M=";
  };

  meta = with lib; {
    description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc";
    homepage = "https://github.com/SoftFever/OrcaSlicer";
    license = licenses.agpl3Only;
    maintainers = with maintainers; [ zhaofengli ovlach pinpox ];
    mainProgram = "orca-slicer";
    platforms = platforms.linux;
  };
})
```
