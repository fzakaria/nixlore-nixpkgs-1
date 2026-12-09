From: "mreichardt95" <mreichardt95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: switch to finalAttrs and appimageTools.wrapType2
Date: Wed, 09 Dec 2026 18:08:02 +0000
Message-ID: <591813.rc4861310375@nixpkgs.nixlore.dev>
In-Reply-To: <591813.patch.beae9052f27e@nixpkgs.nixlore.dev>
References: <591813@nixpkgs.nixlore.dev> <591813.patch.beae9052f27e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591813#discussion_r4861310375
X-GitHub-Login: mreichardt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209180802.CZFObA6KpBSN7NruxxvRI2qDAL7SWRUVJcULSAkMbP8@z>

> diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix

The AppImage bundles an EOL Electron version. We should label the package therefore appropriately. Something like:
```nix
 # Upstream bundles an EOL Electron and only supports the AppImage on Linux.
 # Nixpkgs' Electron can't be used: 41-43 break the overlay's input
 # passthrough, and 44+ removed the sync clipboard API that price-check needs.
 # Switch back to nixpkgs `electron` once upstream moves to a supported version.
 # https://github.com/SnosMe/awakened-poe-trade/issues/1970
 knownVulnerabilities = [ "Uses vendored Electron 40.10.6, which is EOL" ];
```
