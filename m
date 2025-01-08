From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend-rs: init at 1.4.9
Date: Wed, 08 Jan 2025 17:31:21 +0000
Message-ID: <372189.patch.86d2439b0952@nixpkgs.nixlore.dev>
In-Reply-To: <372189@nixpkgs.nixlore.dev>
References: <372189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372189/commits/86d2439b095292f0bcbbecc699f5103ead2075b2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend-rs/package.nix | 72 +++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/wi/windsend-rs/package.nix

diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
new file mode 100644
index 000000000000..35a7ebd46355
--- /dev/null
+++ b/pkgs/by-name/wi/windsend-rs/package.nix
@@ -0,0 +1,72 @@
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
+  cargoHash = "sha256-5tm9VWqtqJXwYjEiygheL7G618fJBTjAJcg5AAECi/M=";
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
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = lib.platforms.linux;
+  };
+}
