From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dewduct: init at 0.2.3
Date: Tue, 04 Jun 2024 18:35:38 +0000
Message-ID: <317265.patch.230ea80a39ae@nixpkgs.nixlore.dev>
In-Reply-To: <317265@nixpkgs.nixlore.dev>
References: <317265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317265/commits/230ea80a39ae5946cf16093bb33c9e14ad64e1cb
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dewduct/package.nix | 96 +++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/de/dewduct/package.nix

diff --git a/pkgs/by-name/de/dewduct/package.nix b/pkgs/by-name/de/dewduct/package.nix
new file mode 100644
index 000000000000..bfcd6bb20287
--- /dev/null
+++ b/pkgs/by-name/de/dewduct/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  cargo,
+  copyDesktopItems,
+  fetchFromGitHub,
+  glib,
+  gtk4,
+  libadwaita,
+  makeDesktopItem,
+  mpv,
+  openssl,
+  pkg-config,
+  rustc,
+  rustPlatform,
+  stdenv,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dewduct";
+  version = "v0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "DaKnig";
+    repo = "DewDuct";
+    rev = finalAttrs.version;
+    hash = "sha256-XNHq5tuogJkdTGq37/mCZVXzrmjE1tKLa3rGOpg6T3Y=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    src = finalAttrs.src;
+    name = "dewduct-${finalAttrs.version}";
+    hash = "sha256-w760JgvCgVXjoZEg44oMP8gjybb858ERJhPYHFUU9H4=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    cargo
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    mpv
+    openssl
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${mpv}/bin"
+    )
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 target/release/dewduct $out/bin/dewduct
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dewduct";
+      exec = "dewduct";
+      type = "Application";
+      desktopName = "DewDuct";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "AudioVideo"
+        "GNOME"
+        "GTK"
+        "Player"
+        "Video"
+      ];
+      keywords = [
+        "YouTube"
+      ];
+    })
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/DaKnig/DewDuct/releases/tag/${finalAttrs.version}";
+    description = "YouTube client for desktop and mobile Linux";
+    homepage = "https://github.com/DaKnig/DewDuct";
+    license = licenses.gpl3Plus;
+    mainProgram = "dewduct";
+    maintainers = with maintainers; [ michaelgrahamevans ];
+    platforms = platforms.linux;
+  };
+})
