From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Fri, 19 Jan 2024 08:49:12 +0000
Message-ID: <281905.c1899995964@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1899995964
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281905` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- airwave
- vinegar
- wineWow64Packages.minimal

  36 packages built:

- exactaudiocopy
- grapejuice
- grapejuice.dist
- pipelight
- playonlinux
- protontricks
- protontricks.dist
- q4wine
- synthesia
- vkd3d
- vkd3d-proton
- winbox
- wine (winePackages.stableFull ,winePackages.unstableFull)
- wine-staging (winePackages.stagingFull)
- wine64 (wine64Packages.stableFull ,wine64Packages.unstableFull)
- wine64Packages.base (wine64Packages.stable ,wine64Packages.unstable)
- winePackages.fonts (wine64Packages.fonts ,wineWow64Packages.fonts ,wineWowPackages.fonts)
- wine64Packages.minimal
- wine64Packages.staging
- wine64Packages.stagingFull
- winePackages.base (winePackages.stable ,winePackages.unstable)
- winePackages.minimal
- winePackages.staging
- wineWow64Packages.base (wineWow64Packages.stable ,wineWow64Packages.unstable)
- wineWow64Packages.full (wineWow64Packages.stableFull ,wineWow64Packages.unstableFull)
- wineWow64Packages.staging
- wineWow64Packages.stagingFull
- wineWowPackages.base (wineWowPackages.stable ,wineWowPackages.unstable)
- wineWowPackages.full (wineWowPackages.stableFull ,wineWowPackages.unstableFull)
- wineWowPackages.minimal
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineasio
- winetricks
- yabridge
- yabridgectl

Build failures:

* `vinegar`: Patch doesn't apply to wine anymore; upstream has deemed it a NOTOURBUG https://bugs.winehq.org/show_bug.cgi?id=55604 so we may need to modify the patch if we want to keep it @nyanbinary
* `airwave`: Missing non-free source file.
* `wineWow64Packages.minimal`:
```
configure: error: MinGW x86_64 compiler not found.
This is an error since --enable-archs=x86_64 was requested.
```
