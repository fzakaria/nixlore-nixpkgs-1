From: "kik4444" <kik4444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: Does not work with lutris
Date: Sat, 01 Jun 2024 17:47:22 +0000
Message-ID: <292620.c2143529075@nixpkgs.nixlore.dev>
In-Reply-To: <292620@nixpkgs.nixlore.dev>
References: <292620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292620#issuecomment-2143529075
X-GitHub-Login: kik4444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this would fix your issue with Lutris, but I recently had a similar issue with running gamescope from steam (e.g. `gamescope -- %command%` in the game's launch options). Running steam from the terminal allowed me to see what the issue is. First it was something about `failed to inherit capabilities`, after disabling cap_sys_nice it said something about missing libraries. Ultimately this is the config that fixed it for me:
```nix
programs = {
    steam.enable = true;
    # Fixes using gamescope in steam
    steam.package = pkgs.steam.override {
      extraPkgs = pkgs:
        with pkgs; [
          xorg.libXcursor
          xorg.libXi
          xorg.libXinerama
          xorg.libXScrnSaver
          libpng
          libpulseaudio
          libvorbis
          stdenv.cc.cc.lib
          libkrb5
          keyutils
        ];
    };

    gamescope.enable = true;
    gamescope.capSysNice = false; # Breaks gamescope in steam

};
```
