From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pypng: ref -> tag, update homepage, 0.20220715.0 -> 0.20231004.0
Date: Thu, 17 Apr 2025 23:48:40 +0000
Message-ID: <399313.c2814214652@nixpkgs.nixlore.dev>
In-Reply-To: <399313@nixpkgs.nixlore.dev>
References: <399313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399313#issuecomment-2814214652
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `python31(2|3)Packages.blocksat-cli` [fails for all platforms](https://hydra.nixos.org/build/293255341)
- `electrum` fails due to qtdeclerative, which does not depend on `pypng`
- `electron-cash` [fails on darwin](https://hydra.nixos.org/build/293972460)
- `electrum-ltc` [fails for all platforms](https://hydra.nixos.org/build/293972458)
- `metasrht` [fails for all platforms](https://hydra.nixos.org/build/294613007)
- `python31(2|3)Packages.netbox` [fails with the same log](https://hydra.nixos.org/build/294086284)

Newly failed:
- `ark-pixel-font`: fails, likely due to `pixel_font_builder` being pinned to `0.0.26`, which requires pypng.
- `python3Packages.magic-wormhole`: depends on `python3Packages.pypng` via `python3Packages.qrcode`
- `python31(2|3)Packages.bilibili-api-python`: depends on `python3Packages.pypng` via `python3Packages.qrcode`
