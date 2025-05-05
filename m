From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skypeforlinux: remove
Date: Mon, 05 May 2025 18:00:44 +0000
Message-ID: <404428.patch.56bae6da7186@nixpkgs.nixlore.dev>
In-Reply-To: <404428@nixpkgs.nixlore.dev>
References: <404428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404428/commits/56bae6da7186dcfece257dba785a85207351b76a
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skype has been shut down in May 2025
https://web.archive.org/web/20250505132201/https://support.microsoft.com/en-us/skype/skype-is-retiring-in-may-2025-what-you-need-to-know-2a7d2501-427f-485e-8be0-2068a9f90472

backport #404374
(cherry picked from commit c96ec3711e6fafdc1da065f9615a3dd89068d5e4)
---
 pkgs/by-name/sk/skypeforlinux/package.nix | 194 ----------------------
 pkgs/top-level/aliases.nix                |   1 +
 2 files changed, 1 insertion(+), 194 deletions(-)
 delete mode 100644 pkgs/by-name/sk/skypeforlinux/package.nix

diff --git a/pkgs/by-name/sk/skypeforlinux/package.nix b/pkgs/by-name/sk/skypeforlinux/package.nix
deleted file mode 100644
index 580538c121f4..000000000000
--- a/pkgs/by-name/sk/skypeforlinux/package.nix
+++ /dev/null
@@ -1,194 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  squashfsTools,
-  writeScript,
-  alsa-lib,
-  atk,
-  cairo,
-  cups,
-  curl,
-  dbus,
-  expat,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  glibc,
-  gnome-keyring,
-  gtk3,
-  libappindicator-gtk3,
-  libnotify,
-  libpulseaudio,
-  libsecret,
-  libv4l,
-  nspr,
-  nss,
-  pango,
-  systemd,
-  wrapGAppsHook3,
-  xorg,
-  at-spi2-atk,
-  libuuid,
-  at-spi2-core,
-  libdrm,
-  mesa,
-  libxkbcommon,
-  libxshmfence,
-}:
-
-let
-
-  # Please keep the version x.y.0.z and do not update to x.y.76.z because the
-  # source of the latter disappears much faster.
-  version = "8.138.0.213";
-  revision = "392";
-
-  rpath =
-    lib.makeLibraryPath [
-      alsa-lib
-      atk
-      at-spi2-atk
-      at-spi2-core
-      cairo
-      cups
-      curl
-      dbus
-      expat
-      fontconfig
-      freetype
-      glib
-      glibc
-      libsecret
-      libuuid
-
-      gdk-pixbuf
-      gtk3
-      libappindicator-gtk3
-
-      gnome-keyring
-
-      libnotify
-      libpulseaudio
-      nspr
-      nss
-      pango
-      stdenv.cc.cc
-      systemd
-
-      libv4l
-      libdrm
-      mesa
-      libxkbcommon
-      libxshmfence
-      xorg.libxkbfile
-      xorg.libX11
-      xorg.libXcomposite
-      xorg.libXcursor
-      xorg.libXdamage
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXi
-      xorg.libXrandr
-      xorg.libXrender
-      xorg.libXtst
-      xorg.libXScrnSaver
-      xorg.libxcb
-    ]
-    + ":${lib.getLib stdenv.cc.cc}/lib64";
-
-  src =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        name = "skypeforlinux-${version}-${revision}.snap";
-        url = "https://api.snapcraft.io/api/v1/snaps/download/QRDEfjn4WJYnm0FzDKwqqRZZI77awQEV_${revision}.snap";
-        hash = "sha512-ZLqmJMkIVlBvflHAXCStEt1T3eZgw/KMBlR754sR7mljIsr0liddGxFu2fjSijEBkx1mzoB+4ErOB/Il0KCXEA==";
-      }
-    else
-      throw "Skype for linux is not supported on ${stdenv.hostPlatform.system}";
-
-in
-stdenv.mkDerivation {
-  pname = "skypeforlinux";
-  inherit version revision;
-
-  system = "x86_64-linux";
-
-  inherit src;
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    glib # For setup hook populating GSETTINGS_SCHEMA_PATH
-  ];
-
-  buildInputs = [ squashfsTools ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    unsquashfs "$src" '/meta/gui/*.desktop' \
-        /usr/share/{doc/skypeforlinux,'icons/hicolor/*/apps/skypeforlinux.png',kservices5,pixmaps,skypeforlinux}
-    sourceRoot=squashfs-root
-
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/bin"
-    mv meta/gui usr/share/applications
-    mv usr/share "$out"
-    ln -s "$out/share/skypeforlinux/skypeforlinux" "$out/bin"
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* -or -name \*.node\* \) ); do
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
-      patchelf --set-rpath ${rpath}:$out/share/skypeforlinux $file || true
-    done
-
-    # Fix the desktop link
-    substituteInPlace "$out/share/applications/"*.desktop \
-      --replace-fail 'Exec=skype ' 'Exec=skypeforlinux ' \
-      --replace-fail 'Icon=''${SNAP}/meta/gui/skypeforlinux.png' 'Icon=skypeforlinux'
-    substituteInPlace "$out/share/kservices5/ServiceMenus/skypeforlinux.desktop" \
-      --replace-fail 'Exec=/usr/bin/skypeforlinux ' 'Exec=skypeforlinux '
-  '';
-
-  passthru.updateScript = writeScript "update-skypeforlinux" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p common-updater-scripts curl jq
-
-    set -eu -o pipefail
-
-    data=$(curl -H 'X-Ubuntu-Series: 16' \
-      'https://api.snapcraft.io/api/v1/snaps/details/skype?channel=stable&fields=download_sha512,revision,version')
-
-    version=$(jq -r .version <<<"$data")
-
-    if [[ "x$UPDATE_NIX_OLD_VERSION" != "x$version" ]]; then
-
-        revision=$(jq -r .revision <<<"$data")
-        hash=$(nix hash to-sri "sha512:$(jq -r .download_sha512 <<<"$data")")
-
-        update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" "$hash"
-        update-source-version --ignore-same-hash --version-key=revision "$UPDATE_NIX_ATTR_PATH" "$revision" "$hash"
-
-    fi
-  '';
-
-  meta = {
-    description = "Linux client for Skype";
-    homepage = "https://www.skype.com";
-    changelog = "https://support.microsoft.com/en-us/skype/what-s-new-in-skype-for-windows-mac-linux-and-web-d32f674c-abb3-40a5-a0b7-ee269ca60831";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.mjoerg ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "skypeforlinux";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dff26c40c918..cf3d51cb4d67 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1125,6 +1125,7 @@ mapAliases {
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
   SkypeExport = skypeexport; # Added 2024-06-12
+  skypeforlinux = throw "Skype has been shut down in May 2025"; # Added 2025-05-05
   slack-dark = throw "'slack-dark' has been renamed to/replaced by 'slack'"; # Converted to throw 2024-10-17
   slurm-llnl = slurm; # renamed July 2017
   snapTools = throw "snapTools was removed because makeSnap produced broken snaps and it was the only function in snapTools. See https://github.com/NixOS/nixpkgs/issues/100618 for more details."; # 2024-03-04;
