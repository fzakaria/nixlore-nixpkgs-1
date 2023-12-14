From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Testing
Date: Thu, 14 Dec 2023 22:11:59 +0000
Message-ID: <274313.patch.bea3ee742a7f@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/bea3ee742a7f180e78adc7985090036d68489f84
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 99 ++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/si/simulide/package.nix

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
new file mode 100644
index 000000000000..84ba3bd45b2c
--- /dev/null
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -0,0 +1,99 @@
+{ lib
+, stdenv
+, fetchbzr
+, substituteAll
+, libsForQt5
+, old ? false
+}:
+
+let
+  versionTable = {
+    old = {
+      version = "0.4.15";
+      release = "SR10";
+      branch = "simulide_0.4.14"; # the branch name does not mach the version for some reason
+      rev = "291";
+      sha256 = "sha256-BBoZr/S2pif0Jft5wrem8y00dXl08jq3kFiIUtOr3LM=";
+    };
+    new = {
+      version = "1.1.0";
+      release = "RC0";
+      branch = "1.1.0";
+      rev = "1909";
+      sha256 = "sha256-AvucduVraSlTXT8Hnpgh9i5Tsxji++vgjAJX1ZFnMs4=";
+    };
+  };
+  versionInfo = if old then versionTable.old else versionTable.new;
+in
+
+stdenv.mkDerivation {
+  pname = "simulide";
+  version = "${versionInfo.version}-${versionInfo.release}";
+
+  src = fetchbzr {
+    url = "https://code.launchpad.net/~arcachofo/simulide/${versionInfo.branch}";
+    inherit (versionInfo) rev sha256;
+  };
+
+  postPatch = ''
+    sed -i resources/simulide.desktop \
+      -e "s|^Exec=.*$|Exec=simulide|" \
+      -e "s|^Icon=.*$|Icon=simulide|"
+    sed -i SimulIDE.pro \
+      -e "s|^VERSION = .*$|VERSION = ${versionInfo.version}|" \
+      -e "s|^RELEASE = .*$|RELEASE = -${versionInfo.release}|" \
+      -e "s|^REV_NO = .*$|REV_NO = ${versionInfo.rev}|" \
+      -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
+  '';
+
+  preConfigure = ''
+    cd build_XX
+  '';
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtserialport
+    libsForQt5.qtmultimedia
+    libsForQt5.qttools
+  ] ++ lib.optional old libsForQt5.qtscript;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ../resources/simulide.desktop $out/share/applications/simulide.desktop
+    install -Dm644 ../resources/icons/hicolor/256x256/simulide.png $out/share/icons/hicolor/256x256/apps/simulide.png
+
+    mkdir -p $out/share/simulide $out/bin
+
+    pushd executables/SimulIDE_*
+    ${lib.optionalString old ''
+      cp -r share/simulide/* $out/share/simulide
+      cp bin/simulide $out/bin/simulide
+    ''}
+    ${lib.optionalString (!old) ''
+      cp -r * $out/share/simulide
+      mv $out/share/simulide/simulide $out/bin/simulide
+    ''}
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A simple real time electronic circuit simulator";
+    longDescription = ''
+      SimulIDE is a simple real time electronic circuit simulator, intended for hobbyist or students
+      to learn and experiment with analog and digital electronic circuits and microcontrollers.
+      It supports PIC, AVR, Arduino and other MCUs and MPUs.
+    '';
+    homepage = "https://simulide.com/";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "simulide";
+    maintainers = with lib.maintainers; [ /* carloscraveiro */ tomasajt ];
+    platforms = lib.platforms.unix;
+  };
+}
