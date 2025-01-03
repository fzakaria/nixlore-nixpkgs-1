From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termusic: move to pkgs/by-name
Date: Fri, 03 Jan 2025 21:15:38 +0000
Message-ID: <370723.patch.04456da1d77a@nixpkgs.nixlore.dev>
In-Reply-To: <370723@nixpkgs.nixlore.dev>
References: <370723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370723/commits/04456da1d77a4a2253b6c51d8a5ecc497b99ae9f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/termusic/default.nix | 99 --------------------
 pkgs/by-name/te/termusic/package.nix         | 99 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 100 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/audio/termusic/default.nix
 create mode 100644 pkgs/by-name/te/termusic/package.nix

diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
deleted file mode 100644
index afc767749a3d..000000000000
--- a/pkgs/applications/audio/termusic/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  alsa-lib,
-  AppKit,
-  CoreAudio,
-  CoreGraphics,
-  dbus,
-  Foundation,
-  fetchFromGitHub,
-  fetchpatch,
-  glib,
-  gst_all_1,
-  IOKit,
-  lib,
-  MediaPlayer,
-  mpv-unwrapped,
-  openssl,
-  pkg-config,
-  protobuf,
-  rustPlatform,
-  Security,
-  sqlite,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "termusic";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "tramhao";
-    repo = "termusic";
-    rev = "v${version}";
-    hash = "sha256-aEkg1j6R86QGn21HBimtZwmjmW1K9Wo+67G4DlpY960=";
-  };
-
-  cargoPatches = [
-    # both following patches can be removed with the follow up release to 0.9.1 as they are cherry-picked from `termusic/master` branch
-    # fix build issue with 0.9.1 release and vendoring producing wrong hash for soundtouch-ffi
-    (fetchpatch {
-      url = "https://github.com/tramhao/termusic/commit/211fc3fe008932d052d31d3b836e8a80eade3cfe.patch";
-      hash = "sha256-11kSI28YonoTe5W31+R76lGhNiN1ZLAg94FrfYiZUAY=";
-    })
-    # fix a bug through previous patch
-    (fetchpatch {
-      url = "https://github.com/tramhao/termusic/commit/2a40b2f366dfa5c1f008c79a3ff5c1bbf53fe10f.patch";
-      hash = "sha256-b7CJ5SqxrU1Jr4GDaJe9sFutDHMqIQxGhXbBFGB6y84=";
-    })
-  ];
-
-  postPatch = ''
-    pushd $cargoDepsCopy/stream-download
-    oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
-    substituteInPlace $cargoDepsCopy/stream-download/src/lib.rs \
-      --replace-warn '#![doc = include_str!("../README.md")]' ""
-    substituteInPlace .cargo-checksum.json \
-      --replace-warn $oldHash $(sha256sum src/lib.rs | cut -d " " -f 1)
-    popd
-  '';
-
-  cargoHash = "sha256-4PprZdTIcYa8y7FwQVrG0ZBg7N/Xe6HDt/z6ZmaHd5Y=";
-
-  useNextest = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    protobuf
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs =
-    [
-      dbus
-      glib
-      gst_all_1.gstreamer
-      mpv-unwrapped
-      openssl
-      sqlite
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      AppKit
-      CoreAudio
-      CoreGraphics
-      Foundation
-      IOKit
-      MediaPlayer
-      Security
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-    ];
-
-  meta = {
-    description = "Terminal Music Player TUI written in Rust";
-    homepage = "https://github.com/tramhao/termusic";
-    license = with lib.licenses; [ gpl3Only ];
-    maintainers = with lib.maintainers; [ devhell ];
-    mainProgram = "termusic";
-  };
-}
diff --git a/pkgs/by-name/te/termusic/package.nix b/pkgs/by-name/te/termusic/package.nix
new file mode 100644
index 000000000000..afc767749a3d
--- /dev/null
+++ b/pkgs/by-name/te/termusic/package.nix
@@ -0,0 +1,99 @@
+{
+  alsa-lib,
+  AppKit,
+  CoreAudio,
+  CoreGraphics,
+  dbus,
+  Foundation,
+  fetchFromGitHub,
+  fetchpatch,
+  glib,
+  gst_all_1,
+  IOKit,
+  lib,
+  MediaPlayer,
+  mpv-unwrapped,
+  openssl,
+  pkg-config,
+  protobuf,
+  rustPlatform,
+  Security,
+  sqlite,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "termusic";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "tramhao";
+    repo = "termusic";
+    rev = "v${version}";
+    hash = "sha256-aEkg1j6R86QGn21HBimtZwmjmW1K9Wo+67G4DlpY960=";
+  };
+
+  cargoPatches = [
+    # both following patches can be removed with the follow up release to 0.9.1 as they are cherry-picked from `termusic/master` branch
+    # fix build issue with 0.9.1 release and vendoring producing wrong hash for soundtouch-ffi
+    (fetchpatch {
+      url = "https://github.com/tramhao/termusic/commit/211fc3fe008932d052d31d3b836e8a80eade3cfe.patch";
+      hash = "sha256-11kSI28YonoTe5W31+R76lGhNiN1ZLAg94FrfYiZUAY=";
+    })
+    # fix a bug through previous patch
+    (fetchpatch {
+      url = "https://github.com/tramhao/termusic/commit/2a40b2f366dfa5c1f008c79a3ff5c1bbf53fe10f.patch";
+      hash = "sha256-b7CJ5SqxrU1Jr4GDaJe9sFutDHMqIQxGhXbBFGB6y84=";
+    })
+  ];
+
+  postPatch = ''
+    pushd $cargoDepsCopy/stream-download
+    oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
+    substituteInPlace $cargoDepsCopy/stream-download/src/lib.rs \
+      --replace-warn '#![doc = include_str!("../README.md")]' ""
+    substituteInPlace .cargo-checksum.json \
+      --replace-warn $oldHash $(sha256sum src/lib.rs | cut -d " " -f 1)
+    popd
+  '';
+
+  cargoHash = "sha256-4PprZdTIcYa8y7FwQVrG0ZBg7N/Xe6HDt/z6ZmaHd5Y=";
+
+  useNextest = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs =
+    [
+      dbus
+      glib
+      gst_all_1.gstreamer
+      mpv-unwrapped
+      openssl
+      sqlite
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AppKit
+      CoreAudio
+      CoreGraphics
+      Foundation
+      IOKit
+      MediaPlayer
+      Security
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ];
+
+  meta = {
+    description = "Terminal Music Player TUI written in Rust";
+    homepage = "https://github.com/tramhao/termusic";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ devhell ];
+    mainProgram = "termusic";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58f4ab07d90a..9b4b711cb15d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1089,7 +1089,7 @@ with pkgs;
 
   tailwindcss = callPackage ../development/tools/tailwindcss { };
 
-  termusic = darwin.apple_sdk_11_0.callPackage ../applications/audio/termusic {
+  termusic = darwin.apple_sdk_11_0.callPackage ../by-name/te/termusic/package.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudio CoreGraphics Foundation IOKit MediaPlayer Security;
   };
 
