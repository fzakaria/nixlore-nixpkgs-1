From: "Loosetooth" <Loosetooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: failed to install network library
Date: Wed, 02 Jul 2025 21:48:50 +0000
Message-ID: <391622.c3029417430@nixpkgs.nixlore.dev>
In-Reply-To: <391622@nixpkgs.nixlore.dev>
References: <391622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391622#issuecomment-3029417430
X-GitHub-Login: Loosetooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just sharing another workaround.

I had to get the latest version of Bambu Studio working due to communication with my printer not working very well after a firmware upgrade.

I am using home-manager. After some hacking I came to the following config, which is based on the .appimage release from the Bambu Studio repo:

```nix
{ pkgs, ... }:
let
  version = "2.1.1";
  appimageName = "Bambu_Studio_ubuntu-24.04_PR-7292.AppImage";
  zipUrl = "https://github.com/bambulab/BambuStudio/releases/download/v02.01.01.52/BambuStudio_ubuntu-24.04_PR-7292.zip";
  zipSha256 = "sha256-0xQqDlW0yHnshy6O7nsmOGT49XsLjf6Y8TPnyohp7Sc=";
  srcZipped = pkgs.fetchzip {
    url = zipUrl;
    sha256 = zipSha256;
  };
  appimagePath = "${srcZipped}/${appimageName}";
  bambu-studio = pkgs.appimageTools.wrapType2 {
    name = "BambuStudio";
    pname = "bambustudio";
    inherit version;
    appimageContents = pkgs.appimageTools.extract {
      src = appimagePath;
    };
    src = appimagePath;
    profile = ''
      export SSL_CERT_FILE="${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
      export GIO_MODULE_DIR="${pkgs.glib-networking}/lib/gio/modules/"
    '';
    extraPkgs = pkgs: with pkgs; [
      cacert
      curl
      glib
      glib-networking
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      webkitgtk_4_1
      pkgs.linuxPackages.nvidia_x11
      libglvnd
      fontconfig
      dejavu_fonts
      liberation_ttf
      libxkbcommon
      hack-font
    ];
  };
in
{
  home.packages = [ bambu-studio ];
  home.file.".local/share/applications/bambustudio.desktop".text = ''
    [Desktop Entry]
    Name=BambuStudio
    GenericName=3D Printing Software
    Icon=BambuStudio
    Exec=GBM_BACKEND=dri bambustudio
    Terminal=false
    Type=Application
    MimeType=model/stl;model/3mf;application/vnd.ms-3mfdocument;application/prs.wavefront-obj;application/x-amf;x-scheme-handler/bambustudio;
    Categories=Graphics;3DGraphics;Engineering;
    StartupNotify=false
  '';
}
```

Which you can then import into your home manager configuration like so:
```nix
  imports = [
    ./bambustudio.nix
  ];
```

For future reference, my current rev of nixpkgs: `7284e2decc982b81a296ab35aa46e804baaa1cfe`.

Please note that if you copy this and you do not have nvidia hardware, that you can remove `pkgs.linuxPackages.nvidia_x11` from the dependencies, as well as `GBM_BACKEND=dri` from the shortcut.

Also, some of the dependencies might actually not be required, I did not check.

## Advantages

On my KDE system I noticed the following advantages compared to the source build:
1. much better styling and icons in the app than with the source build
2. `home` screen actually loads, versus remaining black
3. network library installs just fine

We could actually release `bambustudio-appimage` in nixpkgs, based on the above config, if there is interest.
