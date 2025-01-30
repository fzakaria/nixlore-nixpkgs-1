From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge: misbehaving plugins
Date: Thu, 30 Jan 2025 02:58:53 +0000
Message-ID: <375460.c2623410047@nixpkgs.nixlore.dev>
In-Reply-To: <375460@nixpkgs.nixlore.dev>
References: <375460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375460#issuecomment-2623410047
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downgraded to wine 9.20 using an overlay and the issue still persists.

In my nixconfig I added:

```
let
  pinnedWine = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/da466ad.tar.gz";
    sha256 = "04wc7l07f34aml0f75479rlgj85b7n7wy2mky1j8xyhadc2xjhv5";
  }) {
    system = pkgs.system;
    config = config.nixpkgs.config;
  };
in

{
  nixpkgs.overlays = [
    (self: super: {
      wineWowPackages = super.wineWowPackages // {
        stagingFull = pinnedWine.wineWowPackages.stagingFull;
      };
    })
  ];
```

I then reset yabridge by:

```
 ~  wine --version                                                                                                                                                                                                                                                                    ✔  at 21:53:42 
wine-9.20 (Staging)
 ~  rm -rf ~/.config/yabridge                                                                                                                                                                                                                                                         ✔  at 21:53:46 
rm -rf ~/.local/share/yabridge
 ~  yabridgectl sync --prune                                                                                                                                                                                                                                                          ✔  at 21:53:49 
Setting up VST2, VST3, and CLAP plugins using:
- /run/current-system/sw/lib/libyabridge-chainloader-vst2.so
- /run/current-system/sw/lib/libyabridge-chainloader-vst3.so
- /run/current-system/sw/lib/libyabridge-chainloader-clap.so

Finished setting up 62 plugins (0 new), skipped 3 non-plugin .dll files
```

MIDI CAP still does not know where my mouse is and Reason Rack still does not either.
