From: "TophC7" <TophC7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Citron emu
Date: Wed, 16 Apr 2025 08:10:20 +0000
Message-ID: <369905.c2808757576@nixpkgs.nixlore.dev>
In-Reply-To: <369905@nixpkgs.nixlore.dev>
References: <369905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369905#issuecomment-2808757576
X-GitHub-Login: TophC7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested on this
This is the pkg im currently using for citron, based on [this](https://github.com/knoopx/nix/blob/720729e47d7f41b74a48e5714c1f5ea8c9cbbf48/pkgs/gaming/emulation/citron-emu-bin.nix) working great for me until there's an official one :)
```nix
{ pkgs, ... }:
pkgs.stdenvNoCC.mkDerivation rec {
  pname = "citron-emu";
  version = "0.6.1-canary-refresh";
  src = fetchTarball {
    url = "https://git.citron-emu.org/Citron/Citron/releases/download/v0.6.1-canary-refresh/Citron-Linux-Canary-Refresh_0.6.1_compatibility.tar.gz";
    sha256 = "sha256:00d2mn2pc51gaz47db15q95gkd6x3566a2a8vc0lhq37jvyfq72r";
  };

  runtimeLibs = with pkgs; [
    qt6.qtbase
    ffmpeg
    libusb1
    libva
    SDL2
  ];

  nativeBuildInputs =
    with pkgs;
    [
      autoPatchelfHook
      kdePackages.wrapQtAppsHook
    ]
    ++ runtimeLibs;

  installPhase = ''
      install -Dm755 $src/citron $out/bin/${pname}
      mkdir -p $out/share/applications
      cat > $out/share/applications/${pname}.desktop <<EOF
    [Desktop Entry]
    Name=Citron Emu
    Exec=${pname}
    Icon=applications-games
    Type=Application
    Categories=Utility;
    Terminal=false
    EOF
  '';
}

```
