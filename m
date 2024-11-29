From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabal-desktop: init at 8.0.0
Date: Fri, 29 Nov 2024 04:10:40 +0000
Message-ID: <360039.patch.61c64f9bb91d@nixpkgs.nixlore.dev>
In-Reply-To: <360039@nixpkgs.nixlore.dev>
References: <360039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360039/commits/61c64f9bb91da682c2f89cd7d9f88cfe768c09c1
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cabal-desktop/package.nix | 152 ++++++++++++++++++++++
 1 file changed, 152 insertions(+)
 create mode 100644 pkgs/by-name/ca/cabal-desktop/package.nix

diff --git a/pkgs/by-name/ca/cabal-desktop/package.nix b/pkgs/by-name/ca/cabal-desktop/package.nix
new file mode 100644
index 000000000000..493631b1908a
--- /dev/null
+++ b/pkgs/by-name/ca/cabal-desktop/package.nix
@@ -0,0 +1,152 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  autoPatchelfHook,
+  cairo,
+  cups,
+  dbus,
+  dpkg,
+  expat,
+  fontconfig,
+  glib,
+  glibc,
+  gcc-unwrapped,
+  gdk-pixbuf,
+  gsettings-desktop-schemas,
+  gtk3,
+  libx11,
+  libxscrnsaver,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxtst,
+  libappindicator-gtk3,
+  libcap,
+  libdrm,
+  libgnome-keyring,
+  libgpg-error,
+  libnotify,
+  libsodium,
+  libudev0-shim,
+  libuuid,
+  libxcb,
+  libxshmfence,
+  makeWrapper,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  wrapGAppsHook3,
+}:
+
+let
+
+  dependencies = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    gdk-pixbuf
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    libx11
+    libxscrnsaver
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxrandr
+    libxrender
+    libxtst
+    libappindicator-gtk3
+    libcap
+    libdrm
+    libgnome-keyring
+    libgpg-error
+    libnotify
+    libsodium
+    libudev0-shim
+    libuuid
+    libxcb
+    libxshmfence
+    mesa
+    nspr
+    nss
+    pango
+    stdenv.cc.cc
+  ];
+
+  libPath =
+    lib.makeLibraryPath dependencies + ":" + lib.makeSearchPathOutput "lib" "lib64" dependencies;
+  binPath = lib.makeBinPath dependencies;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cabal-desktop";
+  version = "8.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/cabal-club/cabal-desktop/releases/download/v${finalAttrs.version}/cabal-desktop_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-ajalBzJ1biMu7sF0rLm8gnftPz3SFv8otGptDICaxXc=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  buildInputs = dependencies;
+
+  runtimeDependencies = lib.makeLibraryPath [
+    libudev0-shim
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/cabal-desktop $out/bin $out/lib
+    mv opt/Cabal/* $out/share/cabal-desktop
+    mv usr/share/* $out/share/
+    ln -s $out/share/cabal-desktop/cabal-desktop $out/bin/cabal-desktop
+    runHook preInstall
+
+    makeBinaryWrapper $out/share/cabal-desktop/cabal-desktop $out/bin/cabal-desktop \
+      --prefix LD_LIBRARY_PATH : ${libPath} \
+      --prefix PATH : ${binPath}
+  '';
+
+  preFixup = ''
+    substituteInPlace $out/share/applications/cabal-desktop.desktop \
+      --replace-fail "/opt/Cabal/cabal-desktop" "cabal-desktop"
+  '';
+
+  meta = {
+    homepage = "https://cabal.chat";
+    changelog = "https://github.com/cabal-club/cabal-desktop/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Desktop client for cabal, the p2p/decentralized/offline-first chat platform";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.dansbandit ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
