From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend-rs: init at 1.4.9
Date: Sat, 01 Feb 2025 20:44:04 +0000
Message-ID: <378637.patch.a274057b3833@nixpkgs.nixlore.dev>
In-Reply-To: <378637@nixpkgs.nixlore.dev>
References: <378637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378637/commits/a274057b3833f0e781da9b2d1d5f60d7604afd51
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend-rs/package.nix | 74 +++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/wi/windsend-rs/package.nix

diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
new file mode 100644
index 000000000000..3b2f90726473
--- /dev/null
+++ b/pkgs/by-name/wi/windsend-rs/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  wayland,
+  openssl,
+  glib,
+  gtk3,
+  xdotool,
+  libayatana-appindicator,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "windsend-rs";
+  version = "1.4.9";
+
+  src = fetchFromGitHub {
+    owner = "doraemonkeys";
+    repo = "WindSend";
+    tag = "v${version}";
+    hash = "sha256-jmFhYCUE37yH+TTHq8Q0bO1Lp/p07PnSJDMAOGbhwOM=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-RmtKspTNTd3ZaucuzJk6yfDFRH7wZsOlEyJd2lNApBU=";
+
+  sourceRoot = "${src.name}/windSend-rs";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    wayland
+    openssl
+    glib
+    gtk3
+    xdotool
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "windsend-rs";
+      exec = "wind_send";
+      icon = "windsend-rs";
+      desktopName = "WindSend";
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 icon-192.png $out/share/pixmaps/windsend-rs.png
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath [ libayatana-appindicator ]} $out/bin/wind_send
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Quickly and securely sync clipboard, transfer files and directories between devices";
+    homepage = "https://github.com/doraemonkeys/WindSend";
+    mainProgram = "wind_send";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
+  };
+}
