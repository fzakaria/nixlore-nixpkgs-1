From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nrfconnect-bluetooth-low-energy: init at 4.0.4
Date: Tue, 18 Feb 2025 22:46:51 +0000
Message-ID: <383190.patch.6c11bef8813b@nixpkgs.nixlore.dev>
In-Reply-To: <383190@nixpkgs.nixlore.dev>
References: <383190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383190/commits/6c11bef8813b5f2e38a14473613f8ea606964065
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix

diff --git a/pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix b/pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix
new file mode 100644
index 000000000000..569ae3efe518
--- /dev/null
+++ b/pkgs/by-name/nr/nrfconnect-bluetooth-low-energy/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  segger-jlink-headless,
+  libxshmfence,
+}:
+
+let
+  pname = "nrfconnect-bluetooth-low-energy";
+  version = "4.0.4";
+
+  src = fetchurl {
+    url = "https://github.com/NordicPlayground/pc-nrfconnect-ble-standalone/releases/download/v${version}/nrfconnect-bluetooth-low-energy-${version}-x86_64.AppImage";
+    hash = "sha256-mL8ky/cYjNgfUJgE7W5LFK/w7Ky9Xx6E84UT668HRAk=";
+    name = "${pname}-${version}.AppImage";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [
+    segger-jlink-headless
+    libxshmfence
+  ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/nrfconnect-bluetooth-low-energy.desktop -t $out/share/applications
+    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nrfconnect-bluetooth-low-energy.png \
+      -t $out/share/icons/hicolor/512x512/apps
+    substituteInPlace $out/share/applications/nrfconnect-bluetooth-low-energy.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=nrfconnect-bluetooth-low-energy'
+  '';
+
+  meta = {
+    description = "Nordic Semiconductor Bluetooth low energy app for nRF Connect for Desktop";
+    homepage = "https://docs.nordicsemi.com/bundle/nrf-connect-ble/page/index.html";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ stargate01 ];
+    mainProgram = "nrfconnect-bluetooth-low-energy";
+  };
+}
