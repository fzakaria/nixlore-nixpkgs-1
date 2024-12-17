From: "Lennart-rth" <80266866+lennart-rth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foxglove-studio: init at 2.18.1
Date: Tue, 17 Dec 2024 21:43:58 +0000
Message-ID: <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
In-Reply-To: <366007@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007/commits/1b9ee04dbaf7b102bf062746717a43fe16ee31e9
X-GitHub-Login: lennart-rth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 110 ++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/fo/foxglove-studio/package.nix

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
new file mode 100644
index 000000000000..51fff49a2394
--- /dev/null
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -0,0 +1,110 @@
+{
+  alsa-lib,
+  at-spi2-atk,
+  autoPatchelfHook,
+  cairo,
+  cups,
+  dbus,
+  dpkg,
+  eudev,
+  expat,
+  fetchurl,
+  glib,
+  glibc,
+  gtk3,
+  lib,
+  libdrm,
+  libgcc,
+  libxkbcommon,
+  makeWrapper,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  stdenv,
+  systemd,
+  via,
+  xorg,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "foxglove-studio";
+  version = "2.18.1";
+
+  src = fetchurl {
+    url = "https://get.foxglove.dev/desktop/v${finalAttrs.version}/foxglove-studio-${finalAttrs.version}-linux-amd64.deb";
+    sha256 = "sha256-vHloPOmrr8HR9Su5s84xohh8uCpbG4D9eEqbp+jPsDc=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    cairo
+    cups
+    dbus
+    eudev
+    expat
+    glib
+    glibc
+    gtk3
+    libdrm
+    libgcc.libgcc
+    libxkbcommon
+    mesa
+    nspr
+    nss
+    pango
+    systemd
+    via
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libxcb
+  ];
+
+  preFixup = ''
+    addAutoPatchelfSearchPath "$out/opt/Foxglove Studio/"
+  '';
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -R usr/share opt $out/
+
+    # fix the path in the desktop file
+    substituteInPlace \
+      $out/share/applications/foxglove-studio.desktop \
+      --replace-fail "/opt/Foxglove Studio/foxglove-studio" "foxglove-studio"
+    # symlink the binary to bin/
+    ln -s "$out/opt/Foxglove Studio/foxglove-studio" $out/bin/foxglove-studio
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://foxglove.dev/";
+    description = "Platform enabling robotics teams to record, process, visualize, and collaborate on multimodal robot data";
+    license = lib.licenses.unfree;
+    downloadPage = "https://foxglove.dev/download";
+    changelog = "https://docs.foxglove.dev/changelog/foxglove/v${finalAttrs.version}";
+    platforms = [
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [ lennartrth ];
+    mainProgram = "foxglove-studio";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
