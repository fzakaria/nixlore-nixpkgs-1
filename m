From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qadwaitadecorations: init at 0.1.3
Date: Wed, 01 Nov 2023 13:34:45 +0000
Message-ID: <264774.c1788967497@nixpkgs.nixlore.dev>
In-Reply-To: <264774@nixpkgs.nixlore.dev>
References: <264774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264774#issuecomment-1788967497
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with Shotcut (Qt5) and OBS Studio (Qt6):
```nix
{
  qt = {
    enable = true;
    waylandDecoration = "adwaita";
  };
}
```
![截图 2023-11-01 21-16-13](https://github.com/NixOS/nixpkgs/assets/12882091/5fe3e2eb-9b50-46d0-847a-993b08cafb54)
![截图 2023-11-01 21-16-36](https://github.com/NixOS/nixpkgs/assets/12882091/c6cee165-f8ef-4891-9df7-9797c3857140)

With Qt5 shadows support:
```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      qadwaitadecorations = prev.qadwaitadecorations.override {
        qtwayland = final.qtwayland-patched;
        qt5ShadowsSupport = true;
      };
      qtwayland-patched = final.qt5.qtwayland.overrideAttrs (old: {
        patches = old.patches ++ [
          (final.fetchpatch {
            url = "https://src.fedoraproject.org/rpms/qt5-qtwayland/raw/rawhide/f/qtwayland-decoration-support-backports-from-qt6.patch";
            hash = "sha256-BmSVhQSJ1IRZujAUbdi9lIM7f59OOQPXctig+w7dri8=";
          })
        ];
      });
    })
  ];
  system.replaceRuntimeDependencies = [({
    original = pkgs.qt5.qtwayland;
    replacement = pkgs.qtwayland-patched;
  })];
}
```
![截图 2023-11-01 21-12-03](https://github.com/NixOS/nixpkgs/assets/12882091/38de9384-32a2-44f3-8cd4-c21ff7790e8c)
![截图 2023-11-01 21-11-21](https://github.com/NixOS/nixpkgs/assets/12882091/05b373fa-699e-4f33-94af-b120c204b375)
