From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kunkun
Date: Sun, 23 Feb 2025 14:17:30 +0000
Message-ID: <384482.c2676885993@nixpkgs.nixlore.dev>
In-Reply-To: <384482@nixpkgs.nixlore.dev>
References: <384482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384482#issuecomment-2676885993
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to see this packaged. 

I had to set `services.gnome.gnome-keyring.enable = true;` to get the following to launch, but it is still not functional.

```
{ appimageTools, fetchurl }:
let
  pname = "kunkun";
  version = "0.1.27";

  src = fetchurl {
    url = "https://github.com/kunkunsh/kunkun/releases/download/Kunkun-v${version}/kunkun_${version}_amd64.AppImage";
    hash = "sha256-7riJ/Y9/zMPW7pKm1RvPCLIqJPWiu8QuBqxs91z+f+U=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs =
    pkgs: with pkgs; [
      at-spi2-core
    ];

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/kunkun.desktop -t $out/share/applications/kunkun.desktop
    install -Dm444 ${appimageContents}/kunkun.png -t $out/share/icons/hicolor/512x512/apps/kunkun.png

    # Just for easy reference
    mkdir -p $out/${pname}
    cp -r ${appimageContents}/* $out/${pname}
  '';

  # meta = {
  # };
}
```

This builds. Running it, two empty white windows open, and the tray icon populates the tray and appears functional.

It has the error:

```
Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...
```

Adding below, same behavior:

```
  extraPkgs =
    pkgs: with pkgs; [
      at-spi2-core
      libGL
      libgbm
      mesa
      mesa.drivers
      xorg.libXcomposite
      xorg.libXrandr
      xorg.libxcb
      xorg.libXext
      xorg.libXdamage
      xorg.libXfixes
      xorg.libX11
      xorg.libxshmfence
      libdrm
      wayland
      egl-wayland
    ];
```
```
nix run --impure github:nix-community/nixGL -- ./result/bin/kunkun
```
has same behavior, but with different message:

```
MESA-LOADER: failed to open dri: /nix/store/dax001xkrfy0s09v98ha0rsz4i9cdz8z-mesa-24.3.4-drivers/lib/libgallium-24.3.4.so: undefined symbol: amdgpu_va_get_start_addr (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
[2025-02-23][09:12:02][INFO] main window close requested, hiding
```
