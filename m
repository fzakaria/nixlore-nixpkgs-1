From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge: misbehaving plugins
Date: Thu, 30 Jan 2025 03:13:17 +0000
Message-ID: <375460.c2623424854@nixpkgs.nixlore.dev>
In-Reply-To: <375460@nixpkgs.nixlore.dev>
References: <375460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375460#issuecomment-2623424854
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding `wineWowPackages.stagingFull` won't change `wineWowPackages.staging` which is used by yabridge.

I'd also recommend overriding just yabridge specifically:

```nix
nixpkgs.overlays = [
  (self: super: {
    yabridge = super.yabridge.override {
      wine = pinnedWine.wineWowPackages.staging;
    };

    yabridgectl = super.yabridgectl.override {
      wine = pinnedWine.wineWowPackages.staging;
    };
  })
];
```
