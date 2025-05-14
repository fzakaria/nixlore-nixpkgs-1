From: "skwig" <16136203+skwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freelens-bin: init at 1.6.1
Date: Wed, 14 May 2025 19:03:47 +0000
Message-ID: <407120.patch.a52c90da61a0@nixpkgs.nixlore.dev>
In-Reply-To: <407120@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120/commits/a52c90da61a012e7be9a3ba98fa9d7ffacbfabce
X-GitHub-Login: skwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freelens-bin/darwin.nix  | 32 ++++++++++
 pkgs/by-name/fr/freelens-bin/linux.nix   | 30 ++++++++++
 pkgs/by-name/fr/freelens-bin/package.nix | 74 ++++++++++++++++++++++++
 3 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/fr/freelens-bin/darwin.nix
 create mode 100644 pkgs/by-name/fr/freelens-bin/linux.nix
 create mode 100644 pkgs/by-name/fr/freelens-bin/package.nix

diff --git a/pkgs/by-name/fr/freelens-bin/darwin.nix b/pkgs/by-name/fr/freelens-bin/darwin.nix
new file mode 100644
index 000000000000..4d1b95906af5
--- /dev/null
+++ b/pkgs/by-name/fr/freelens-bin/darwin.nix
@@ -0,0 +1,32 @@
+{
+  stdenvNoCC,
+  pname,
+  version,
+  src,
+  meta,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R "Lens.app" "$out/Applications/Lens.app"
+
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+}
diff --git a/pkgs/by-name/fr/freelens-bin/linux.nix b/pkgs/by-name/fr/freelens-bin/linux.nix
new file mode 100644
index 000000000000..bb3731be8fb3
--- /dev/null
+++ b/pkgs/by-name/fr/freelens-bin/linux.nix
@@ -0,0 +1,30 @@
+{
+  pname,
+  version,
+  src,
+  meta,
+  appimageTools,
+  makeWrapper,
+}:
+let
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+in
+appimageTools.wrapType2 {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname} $out/bin/freelens
+    wrapProgram $out/bin/freelens --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    install -m 444 -D ${appimageContents}/freelens.desktop $out/share/applications/freelens.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/freelens.png $out/share/icons/hicolor/512x512/apps/freelens.png
+    substituteInPlace $out/share/applications/freelens.desktop --replace-fail 'Exec=AppRun' 'Exec=freelens'
+  '';
+}
diff --git a/pkgs/by-name/fr/freelens-bin/package.nix b/pkgs/by-name/fr/freelens-bin/package.nix
new file mode 100644
index 000000000000..2b59383dd753
--- /dev/null
+++ b/pkgs/by-name/fr/freelens-bin/package.nix
@@ -0,0 +1,74 @@
+{
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  lib,
+  appimageTools,
+  makeWrapper,
+  undmg,
+}:
+
+let
+
+  pname = "freelens-bin";
+  version = "1.6.1";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
+      hash = "sha256-RiA9OWcs6goRPN8dGsLV3ViBe/ZWB3M7yzTmDHgB3mo=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-arm64.AppImage";
+      hash = "sha256-hYkI9N8fnEIcj7bPp0lXcB89OZ0kzcd2RrJs3htg6Qo=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-macos-amd64.dmg";
+      hash = "sha256-JXqMaw5KlronrpNYNU0YcVwRddHRrK/Y5b5NE3y5BA8=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-macos-arm64.dmg";
+      hash = "sha256-0Eg3xBE+yjNvNjloUAJJMpY9h7ifgV+4G3a+EvbXL+Q=";
+    };
+  };
+
+  src = fetchurl {
+    inherit (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")) url hash;
+  };
+
+  meta = {
+    description = "Free IDE for Kubernetes";
+    longDescription = ''
+      Freelens is a free and open-source user interface designed for managing Kubernetes clusters. It provides a standalone application compatible with macOS, Windows, and Linux operating systems, making it accessible to a wide range of users. The application aims to simplify the complexities of Kubernetes management by offering an intuitive and user-friendly interface.
+    '';
+    homepage = "https://github.com/freelensapp/freelens/";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ skwig ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "freelens";
+  };
+
+in
+if stdenv.hostPlatform.isDarwin then
+  import ./darwin.nix {
+    inherit
+      stdenvNoCC
+      pname
+      version
+      src
+      meta
+      undmg
+      ;
+  }
+else
+  import ./linux.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      appimageTools
+      makeWrapper
+      ;
+  }
