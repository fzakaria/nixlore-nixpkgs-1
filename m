From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Mon, 06 May 2024 23:40:59 +0000
Message-ID: <309293.c2097101203@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2097101203
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've narrowed it down on my machine to electron bumping to chromium 122 during electron 29's release.

Test with the following:

```
mkdir /tmp/tetrio
cd /tmp/tetrio
NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:nixos/nixpkgs/nixos-unstable#nodejs github:nixos/nixpkgs/nixos-unstable#steam-run
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/nixos-unstable#tetrio-desktop
# Last known good
steam-run npx electron@v29.0.0-alpha.7 ./result/share/TETR.IO/app.asar
# First bad tag
steam-run npx electron@v29.0.0-alpha.8 ./result/share/TETR.IO/app.asar
# This is still present in latest nightly
```

From https://github.com/electron/electron/compare/v29.0.0-alpha.7...v29.0.0-alpha.8 the most obvious is the chromium 122 import.

The console shows `PixiJS 6.1.3 - WebGL 2` so perhaps upgrading to a recent version would help as this version is from 2021.

I've reported this to upstream at https://github.com/tetrio/issues/issues/1268
