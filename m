From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ruffle-bin: init at 2025-01-13 (#285887)
Date: Mon, 13 Jan 2025 18:32:28 +0000
Message-ID: <373520.patch.f7976d21508c@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520/commits/f7976d21508c068d4dccf7a9c0d5fec5c49234e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle-bin/package.nix | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ru/ruffle-bin/package.nix

diff --git a/pkgs/by-name/ru/ruffle-bin/package.nix b/pkgs/by-name/ru/ruffle-bin/package.nix
new file mode 100644
index 000000000000..eba8c41733ed
--- /dev/null
+++ b/pkgs/by-name/ru/ruffle-bin/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  alsa-lib,
+  wayland,
+  libxkbcommon,
+  vulkan-loader,
+  xorg,
+  nix-update-script,
+  xorgSupport ? stdenvNoCC.hostPlatform.isLinux,
+}:
+let
+  pname = "ruffle-bin";
+  version = "nightly-2025-01-13";
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+
+  x86_64-linux = stdenvNoCC.mkDerivation (finalAttrs: {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+
+    src = fetchurl {
+      url = "https://github.com/ruffle-rs/ruffle/releases/download/${finalAttrs.version}/ruffle-nightly-${
+        builtins.replaceStrings [ "-" ] [ "_" ] (lib.strings.removePrefix "nightly-" finalAttrs.version)
+      }-linux-x86_64.tar.gz";
+      hash = "sha256-pn+3cWgMnH06VCBgRxVGB9Dx9Kxq5IAm6ytLa744OOY=";
+    };
+
+    nativeBuildInputs = [
+      wrapGAppsHook3
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      alsa-lib # libasound.so.2
+    ];
+
+    runtimeDependencies =
+      [
+        wayland
+        libxkbcommon
+        vulkan-loader
+      ]
+      ++ lib.optionals xorgSupport [
+        xorg.libX11
+        xorg.libXcursor
+        xorg.libXi
+        xorg.libxcb
+        xorg.libXrender
+      ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 -t $out/bin/ ruffle
+      install -Dm644 -t $out/share/icons/hicolor/scalable/apps/ extras/rs.ruffle.Ruffle.svg
+      install -Dm644 -t $out/share/applications/ extras/rs.ruffle.Ruffle.desktop
+      install -Dm644 -t $out/share/metainfo/ extras/rs.ruffle.Ruffle.metainfo.xml
+      install -Dm644 -t $out/share/doc/ruffle LICENSE.md
+      install -Dm644 -t $out/share/doc/ruffle README.md
+
+      runHook postInstall
+    '';
+  });
+
+  # TODO: Add Darwin support.
+  darwin = null;
+
+  meta = {
+    description = "Nightly pre-built binary release of ruffle, the Adobe Flash Player emulator";
+    homepage = "https://ruffle.rs/";
+    license = [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    downloadPage = "https://ruffle.rs/downloads";
+    changelog = "https://github.com/ruffle-rs/ruffle/releases/tag/nightly-${version}";
+    maintainers = [ ];
+    platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "ruffle";
+  };
+in
+if stdenvNoCC.hostPlatform.isDarwin then darwin else x86_64-linux
