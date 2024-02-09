From: "Marcelo Amancio de Lima Santos" <contact@maxhero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voicevox-linux-cpu: init at 0.15.2
Date: Fri, 09 Feb 2024 02:34:37 +0000
Message-ID: <287354.patch.27e5ea0e947a@nixpkgs.nixlore.dev>
In-Reply-To: <287354@nixpkgs.nixlore.dev>
References: <287354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287354/commits/27e5ea0e947a126dba77dedb14d7a7a0306fc487
X-GitHub-Login: themaxhero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/voicevox/default.nix | 90 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/tools/audio/voicevox/default.nix

diff --git a/pkgs/tools/audio/voicevox/default.nix b/pkgs/tools/audio/voicevox/default.nix
new file mode 100644
index 000000000000..3b42381e71c4
--- /dev/null
+++ b/pkgs/tools/audio/voicevox/default.nix
@@ -0,0 +1,90 @@
+{ lib
+, nodejs_18
+, p7zip
+, nodePackages
+, fetchFromGitHub
+, makeWrapper
+, makeDesktopItem
+, copyDesktopItems
+, buildNpmPackage
+, electron_27-bin
+, electron
+}:
+
+buildNpmPackage rec {
+  pname = "voicevox-linux-cpu";
+  version = "0.15.2";
+
+  src = fetchFromGitHub {
+    owner = "VOICEVOX";
+    repo = "voicevox";
+    rev = "${version}";
+    hash = "sha256-1xOOS3lsnZ1WWzQ5vLrkwOSwWwQjYhecWJV4mBMyVqU=";
+  };
+
+  #patches = [ ./remove-npm-restriction.patch ];
+
+  npmDepsHash = "sha256-Ay7Q62HFXb7O2P0P1LNpxfM7j+dwWDyFUiqXrEo45j8=";
+  npmBuildScript = "electron:build_dir";
+
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  nodejs = nodejs_18;
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    p7zip
+    electron_27-bin
+  ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "<9" ""  
+    substituteInPlace package.json \
+      --replace-fail "&& node build/download7z.js" ""
+    ln -s ${p7zip}/bin/7z build/vendored/7z/7zzs
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/lib/voicevox"
+    mkdir -p "$out/share/icons/hicolor/1024x1024/apps"
+    install -Dm644 ./deps/voicevox/public/icon.png $out/share/icons/hicolor/256x256/apps/voicevox.png
+
+    makeWrapper "${electron}/bin/electron" "$out/bin/voicevox" \
+      --add-flags "$out/share/lib/voicevox/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  distPhase = "true";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = "voicevox";
+      desktopName = "VOICEVOX";
+      genericName = "Voice Synthesizer";
+      comment = meta.description;
+      categories = ["Audio"];
+      startupWMClass = pname;
+    })
+  ];
+
+
+  meta = with lib; {
+    description = "無料で使える中品質なテキスト読み上げソフトウェア、VOICEVOXのエディター";
+    homepage = "https://voicevox.hiroshiba.jp/";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ maxhero ];
+    mainProgram = "voicevox";
+    inherit (electron.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51bcd351b960..142f0da2085b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2121,6 +2121,8 @@ with pkgs;
 
   vitess = callPackage ../development/tools/database/vitess { };
 
+ voicevox = callPackage ../tools/audio/voicevox { };
+
   voms = callPackage ../tools/networking/voms { };
 
   vopono = callPackage ../tools/networking/vopono { };
