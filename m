From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM astronaut theme does not work (not qt6 compatible?)
Date: Sun, 22 Sep 2024 15:47:51 +0000
Message-ID: <343702.c2366845565@nixpkgs.nixlore.dev>
In-Reply-To: <343702@nixpkgs.nixlore.dev>
References: <343702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343702#issuecomment-2366845565
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `sddm-astronaut` is only qt6 compatible and you're using qt5.

The `package` snippet should enable sddm on your system. 
```nix
services.displayManager.sddm = {
  package = pkgs.kdePackages.sddm; # qt6 sddm version
};
```

You'll also need to add the theme to extraPackages to make sddm inherit the right dependencies
```nix
  extraPackages = [sddm-astronaut];
```

Note that the new command is `sddm-greeter-qt6`.

I should probably add an error message if you try to set the theme to `sddm-astronaut-theme` with qt5 sddm but the problem is that I'm only maintaining the theme and not the nix module.

You also need to match nixpkgs version so if you use stable sddm it won't work at all.

I know it kinda sucks that you have to install this package differently...
The sddm theme situation is a bit ugly rn. No promises but I'll probably fix it up sooner or later.

Could you tell me if it works now?
