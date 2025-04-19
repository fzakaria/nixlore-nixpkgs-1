From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: XnViewMP Image and Video management
Date: Sat, 19 Apr 2025 13:09:27 +0000
Message-ID: <339634.c2816701368@nixpkgs.nixlore.dev>
In-Reply-To: <339634@nixpkgs.nixlore.dev>
References: <339634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339634#issuecomment-2816701368
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I packaged this based on the provided appimage ([#399297](https://github.com/NixOS/nixpkgs/pull/399297)). Does this cover your use cases?

Thanks for the effort. I will test it shortly.

> Does this cover your use cases?

The appimage is a self-contained package, which means it may not allow for greater scope and flexibility in terms of customizing the program. For instance, using an overlay a user could replace the internally packaged `exiftools` in folder 'AddOn' with an updated version, or override the icon and theme files in folder 'UI'.

I already successfully built a semi-working derivation from the 'linux-x64' package. However, I don't know how to correctly resolve QT dependencies; it's beyond my abilities atm as this is my first attempt at building a derivation.

Here is the derivation I am using. It currently breaks when opening a video **within the internal video player**. Everything else seems to be working. Although I haven't tested any of the photo editing and conversion features. My use case for xnviewmp is only as a media organizer and viewer.

Ideally, we could package multiple versions of the program within the same derivation file, xnviewmp-wrapped (appimage) and xnviewmp (unwrapped). Which is what some programs do in nixpkgs. This would require contributors to make such commits.

```
{
  alsa-lib,
  autoPatchelfHook,
  curl,
  fetchurl,
  ffmpeg,
  fontconfig,
  freetype,
  gdk-pixbuf,
  genericUpdater,
  gst_all_1,
  gtk2-x11,
  gtk3-x11,
  gtk3,
  lib,
  libgcc,
  libpulseaudio,
  libstdcxx5,
  libva,
  libvdpau,
  libxml2,
  libz,
  makeWrapper,
  mesa,
  openexr_3,
  perl,
  pkgs,
  stdenv,
  writeShellScript,
  xorg,
  ...
}:

stdenv.mkDerivation rec {
  pname = "xnviewmp";
  version = "1.8.6";

  src = fetchurl {
    url = "https://download.xnview.com/old_versions/XnView_MP/XnView_MP-${version}-linux-x64.tgz";
    hash = "sha256-D4MAyN5nqU8ITejdzROAwDAiD1vAZQ4LqMU8AnvExZY=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
  ];

  autoPatchelfIgnoreMissingDeps = [
    "libOpenEXRCore-3_2.so.29"
    "libOpenEXR-3_2.so.29"
    "libcrypto.so.1.0.0"
  ];

  buildInputs = [
    alsa-lib
    ffmpeg
    fontconfig
    freetype
    gdk-pixbuf
    gst_all_1.gst-libav
    gst_all_1.gst-plugins-base
    gst_all_1.gstreamer
    gtk2-x11
    gtk3
    gtk3-x11
    libgcc
    libpulseaudio
    libstdcxx5
    libva
    libvdpau
    libxml2
    libz
    mesa
    openexr_3
    perl
    xorg.libX11
    xorg.libxcb
    xorg.xcbutilimage
    xorg.xcbutilkeysyms
    xorg.xcbutilrenderutil
    xorg.xcbutilwm
  ];

  dontBuild = true;

  unpackPhase = ''
    tar -xzf $src
  '';

  installPhase = ''
    runHook preInstall

    install -d -m 755 $out/opt/${pname}
    install -d -m 755 $out/share/applications
    install -d -m 755 $out/share/pixmaps
    install -d -m 755 $out/bin

    cp -a XnView/* $out/opt/${pname}

    install -D -m 644 XnView/license.txt $out/share/licenses/${pname}/LICENSE
    install -m 644 XnView/XnView.desktop $out/share/applications/${pname}.desktop
    mv $out/opt/${pname}/xnview*.png $out/share/pixmaps
    ln -s $out/opt/${pname}/xnview.sh $out/bin/${pname}

    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace-fail "TryExec=/opt/XnView/xnview.sh" "TryExec=$out/opt/${pname}/xnview.sh" \
      --replace-fail "Exec=/opt/XnView/xnview.sh %F" "Exec=$out/opt/${pname}/xnview.sh %F" \
      --replace-fail "Icon=/opt/XnView/xnview.png" "Icon=xnview"

    # Include additional mime-types
    sed -i 's/MimeType=.*/MimeType=/' $out/share/applications/${pname}.desktop
    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace-fail "MimeType=" "MimeType=image/xnf;image/bmp;image/gif;image/x-portable-bitmap;image/x-portable-pixmap;image/x-psd;image/x-tga;image/x-xbitmap;image/tiff;image/jpeg;image/x-psd;image/png;image/x-icon;image/x-xpixmap;image/svg+xml;"

    rm -f $out/opt/${pname}/XnView.desktop
    chmod 644 $out/share/pixmaps/*
    chmod 755 $out/opt/${pname}/XnView
    chmod 755 $out/opt/${pname}/AddOn/exiftool

    runHook postInstall
  '';

  shellHook = ''
    wrapProgram "$out/opt/${pname}/XnView" \
      --set dirname "$out/opt/${pname}" \
      --set LD_LIBRARY_PATH "$dirname/lib:$dirname/Plugins:$LD_LIBRARY_PATH" \
      --set QT_PLUGIN_PATH "$dirname/lib:$QT_PLUGIN_PATH"
  '';

  passthru.updateScript = genericUpdater {
    versionLister = writeShellScript "xnviewmp-versionLister" ''
      ${curl}/bin/curl -Ls "https://download.xnview.com/old_versions/XnView_MP/" | \
      grep -oP '(\d+\.\d+(\.\d+)?)-linux-x64\.tgz' | sed 's/-linux-x64\.tgz//g' | sort -u
    '';
  };

  meta = {
    description = "Photo and video viewer and management tool";
    homepage = "https://www.xnview.com/en/xnviewmp";
    changelog = "https://www.xnview.com/mantisbt/view_all_set.php?type=1&project_id=1&fixed_in_version=${version}";
    license = lib.licenses.unfree;
    platforms = lib.platforms.linux;
    longDescription = ''
      XnView MP is a media browser, manager, and image converter.
    '';
    maintainers = with lib.maintainers; [neuronx];
    mainProgram = "xnviewmp";
  };
}
```
