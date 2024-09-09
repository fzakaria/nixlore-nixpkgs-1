From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Mon, 09 Sep 2024 04:28:00 +0000
Message-ID: <322970.c2337088401@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2337088401
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extremely hacky, but I managed to get it working on my machine again (KDE):
```nix
{ pkgs }:

pkgs.zoom-us.overrideAttrs (attrs: {
  nativeBuildInputs = (attrs.nativeBuildInputs or []) ++ [ pkgs.bbe ];
  postFixup = ''
    cp $out/opt/zoom/zoom .
    bbe -e 's/\0manjaro\0/\0nixos\0\0\0/' < zoom > $out/opt/zoom/zoom
  '' + (attrs.postFixup or "") + ''
    sed -i 's|Exec=|Exec=env XDG_CURRENT_DESKTOP="gnome" |' $out/share/applications/Zoom.desktop
  '';
})
```
Then in the settings under "Share Screen" -> Advanced, set the Screen Capture mode on Wayland to be "Pipewire Mode".

Based on an [old fix for zoom](https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1315671165)
