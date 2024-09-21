From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsukimi: init at 0.12.2
Date: Sat, 21 Sep 2024 15:08:51 +0000
Message-ID: <343517.patch.e0b9f52b9441@nixpkgs.nixlore.dev>
In-Reply-To: <343517@nixpkgs.nixlore.dev>
References: <343517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343517/commits/e0b9f52b9441a55b8053b1bd71570c99357a1981
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsukimi/package.nix | 96 +++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ts/tsukimi/package.nix

diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
new file mode 100644
index 000000000000..fc984dde21a0
--- /dev/null
+++ b/pkgs/by-name/ts/tsukimi/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  mpv-unwrapped,
+  ffmpeg,
+  libadwaita,
+  gst_all_1,
+  openssl,
+  libepoxy,
+  wrapGAppsHook4,
+  makeDesktopItem,
+  copyDesktopItems,
+  stdenv,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tsukimi";
+  version = "0.12.2";
+
+  src = fetchFromGitHub {
+    owner = "tsukinaha";
+    repo = "tsukimi";
+    rev = "v${version}";
+    hash = "sha256-pJ+SUNGQS/kqBdOg21GgDeZThcjnB0FhgG00qLfqxYA=";
+  };
+
+  cargoHash = "sha256-PCJiSyfEgK8inzoRmRvnAU50kLnyVhNrgLrwtBUFpIU=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    copyDesktopItems
+  ];
+
+  buildInputs =
+    [
+      mpv-unwrapped
+      ffmpeg
+      libadwaita
+      openssl
+      libepoxy
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+      gst-libav
+    ]);
+
+  doCheck = false; # tests require networking
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Tsukimi";
+      exec = "tsukimi";
+      type = "Application";
+      icon = "tsukimi";
+      categories = [ "AudioVideo" ];
+      startupWMClass = "moe.tsuna.tsukimi";
+      desktopName = "Tsukimi";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace build.rs \
+      --replace-fail 'i18n/locale' "$out/share/locale"
+
+    substituteInPlace src/main.rs \
+      --replace-fail '/usr/share/locale' "$out/share/locale"
+  '';
+
+  postInstall = ''
+    install -Dm644 moe.tsuna.tsukimi.gschema.xml -t $out/share/glib-2.0/schemas
+    glib-compile-schemas $out/share/glib-2.0/schemas
+
+    install -Dm644 resources/ui/icons/tsukimi.png -t $out/share/pixmaps
+  '';
+
+  meta = {
+    description = "Simple third-party Emby client, featured with GTK4-RS, MPV and GStreamer";
+    homepage = "https://github.com/tsukinaha/tsukimi";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      merrkry
+      aleksana
+    ];
+    mainProgram = "tsukimi";
+    platforms = lib.platforms.linux;
+    # libmpv2 crate fail to compile
+    # expected raw pointer `*const u8` found raw pointer `*const i8`
+    broken = stdenv.isAarch64;
+  };
+}
