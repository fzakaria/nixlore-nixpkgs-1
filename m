From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Tue, 23 Jan 2024 19:08:08 +0000
Message-ID: <283285.patch.89d07dc481b4@nixpkgs.nixlore.dev>
In-Reply-To: <283285@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285/commits/89d07dc481b49634acd546f6f6a311acd9968dbf
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the work from this Gist by @sepiabrown:
https://gist.github.com/sepiabrown/0dbca7da5610055991ad04bbeb461fed

And also from AUR package:
https://aur.archlinux.org/packages/chrome-remote-desktop
---
 .../ch/chrome-remote-desktop/package.nix      | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/ch/chrome-remote-desktop/package.nix

diff --git a/pkgs/by-name/ch/chrome-remote-desktop/package.nix b/pkgs/by-name/ch/chrome-remote-desktop/package.nix
new file mode 100644
index 000000000000..60fc3252ef5e
--- /dev/null
+++ b/pkgs/by-name/ch/chrome-remote-desktop/package.nix
@@ -0,0 +1,114 @@
+{ stdenvNoCC
+, lib
+, autoPatchelfHook
+, dpkg
+, fetchurl
+, glib
+, gtk3
+, libdrm
+, libutempter
+, mesa
+, nss
+, pam
+, python3
+, shadow
+, xorg
+}:
+
+let
+  replacePrefix = "/opt/google/chrome-remote-desktop";
+in
+stdenvNoCC.mkDerivation rec {
+  name = "chrome-remote-desktop";
+  # Get the latest version from:
+  # https://dl.google.com/linux/chrome-remote-desktop/deb/dists/stable/main/binary-amd64/Packages
+  version = "120.0.6099.24";
+  src = fetchurl {
+    url = "https://dl.google.com/linux/chrome-remote-desktop/deb/pool/main/c/chrome-remote-desktop/chrome-remote-desktop_${version}_amd64.deb";
+    hash = "sha256-HA1sMR/v3b7u1GaCTzqdAV4Ov5mrRoYU4vPdyEYnX2Y=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libdrm
+    libutempter
+    mesa
+    nss
+    pam
+    xorg.libX11
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libXtst
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    ${dpkg}/bin/dpkg -x $src $out
+
+    runHook postUnpack
+  '';
+
+  patchPhase = ''
+    runHook prePatch
+
+    sed \
+      -e '/^.*sudo_command =/ s/"gksudo .*"/"pkexec"/' \
+      -e '/^.*command =/ s/s -- sh -c/s sh -c/' \
+      -i $out/opt/google/chrome-remote-desktop/chrome-remote-desktop
+
+    substituteInPlace $out/lib/systemd/system/chrome-remote-desktop@.service \
+      --replace /opt/google/chrome-remote-desktop/chrome-remote-desktop '${placeholder "out"}/bin/chrome-remote-desktop'
+
+    substituteInPlace $out/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_desktop.json \
+      --replace ${replacePrefix}/native-messaging-host $out/${replacePrefix}/native-messaging-host \
+      --replace ${replacePrefix}/remote-assistance-host $out/${replacePrefix}/remote-assistance-host
+
+    substituteInPlace $out/${replacePrefix}/chrome-remote-desktop \
+      --replace /usr/bin/python3 ${python3.withPackages (ps: with ps; [ psutil pyxdg packaging ])}/bin/python3 \
+      --replace '"Xvfb"' '"${xorg.xorgserver}/bin/Xvfb"' \
+      --replace '"Xorg"' '"${xorg.xorgserver}/bin/Xorg"' \
+      --replace '"xrandr"' '"${xorg.xrandr}/bin/xrandr"' \
+      --replace /usr/lib/xorg/modules ${xorg.xorgserver}/lib/xorg/modules \
+      --replace xdpyinfo ${xorg.xdpyinfo}/bin/xdpyinfo \
+      --replace /usr/bin/sudo /run/wrappers/bin/sudo \
+      --replace /usr/bin/pkexec /run/wrappers/bin/pkexec \
+      --replace /usr/bin/gpasswd ${shadow}/bin/gpasswd \
+      --replace /usr/bin/groupadd ${shadow}/bin/groupadd
+
+    runHook postPatch
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    for i in "$out/opt/google/chrome-remote-desktop/"*; do
+      if [[ ! -x "$i" ]]; then
+        continue
+      fi
+      ln -s "$i" "$out/bin/"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Access your computer or share your screen with others using your phone, tablet, or another device";
+    homepage = "https://remotedesktop.google.com/";
+    platforms = [ "x86_64-linux" ];
+    license = with lib.licenses; [ unfree ];
+    mainProgram = "chrome-remote-desktop";
+    maintainers = with lib.maintainers; [ thiagokokada ];
+  };
+}
