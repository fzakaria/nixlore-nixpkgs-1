From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 12:59:35 +0000
Message-ID: <396271.c2780710970@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780710970
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wrapQt should not be used either, to avoid mixing incompatible qt versions

What if we swap out vendored Qt6 with nixpkgs' versions? As long as it's still qt6 that should work, no? At least on the current version it builds and runs correctly with the following drv:

```nix
{
  lib,
  stdenv,
  fetchurl,
  dpkg,
  kdePackages,
  gtk3,
  atk,
  cairo,
  gdk-pixbuf,
  pango,
  openssl,
  icu73,
  libdrm,
  mysql80,
  autoPatchelfHook,
  patchelf, # needed for manual workaround
  desktop-file-utils,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "freedownloadmanager";
  version = "6.26.1.6177";

  src = fetchurl {
    url = "http://debrepo.freedownloadmanager.org/pool/main/f/freedownloadmanager/freedownloadmanager_${finalAttrs.version}_amd64.deb";
    hash = "sha256-yjyRB/4vnVXB8ZmicZxsrENCCUtp7bRR0YY5x0JtmTg=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    patchelf
    kdePackages.wrapQtAppsHook
    desktop-file-utils
  ];

  buildInputs =
    with kdePackages; [
      # Qt6 dependencies
      qtbase
      qtdeclarative
      qtmultimedia
      qtwayland
      qt5compat

      # GTK3 dependencies
      gtk3
      atk
      cairo
      gdk-pixbuf
      pango

      # misc dependencies
      mysql80
      openssl
      icu73

      libdrm
    ];

  # Note: autoPatchelfIgnoreMissing = [ ... ] failed during testing (NixOS unstable 24.11, 2025-04-05).
  # So I used a manual patchelf in installPhase as a workaround. You can see my commit message for more information.

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/opt/freedownloadmanager $out/share/pixmaps

    cp -r opt/freedownloadmanager/* $out/opt/freedownloadmanager/
    cp -r usr/share/* $out/share/

    ln -s $out/opt/freedownloadmanager/fdm $out/bin/fdm
    ln -s $out/opt/freedownloadmanager/icon.png $out/share/pixmaps/freedownloadmanager.png

    desktop-file-edit \
      --set-key=Exec --set-value=fdm \
      --set-key=Icon --set-value=freedownloadmanager \
      "$out/share/applications/freedownloadmanager.desktop"

    echo "Attempting to manually remove optional SQL dependencies..."
    local sql_plugin_dir="$out/opt/freedownloadmanager/plugins/sqldrivers"

    if [ -f "$sql_plugin_dir/libqsqlmimer.so" ]; then
      patchelf --remove-needed libmimerapi.so "$sql_plugin_dir/libqsqlmimer.so" \
        || echo "Warning: Failed to remove libmimerapi.so dependency from libqsqlmimer.so (or already removed/not found)."
    else
       echo "Info: libqsqlmimer.so not found, skipping patchelf."
    fi

    echo "Manual SQL dependency removal finished."

    runHook postInstall
  '';

  postFixup = ''
    # remove libs that are present in nixpkgs
    rm -f $out/opt/freedownloadmanager/lib/libQt6*.so.6
    rm -f $out/opt/freedownloadmanager/lib/libicu*.so.73
    rm -f $out/opt/freedownloadmanager/lib/libcrypto.so*
    rm -f $out/opt/freedownloadmanager/lib/libssl.so*
    rm -rf $out/opt/freedownloadmanager/qml
  '';

  meta = {
    description = "Download manager supporting many protocols";
    homepage = "https://www.freedownloadmanager.org";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ scriptod911 ];
    mainProgram = "fdm";
  };
})
```

Note that I removed all of the lower-level xcb/pulse/gst libs and removed one of the `patchelf --remove-needed` calls (because again, `mysql80` exists in nixpkgs). That should be much simpler, no?
