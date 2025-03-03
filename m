From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] bs-manager: init at 1.5.2
Date: Mon, 03 Mar 2025 09:18:59 +0000
Message-ID: <386652.patch.741b5f86e167@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/741b5f86e167d44267f2e63f07fdae12c4f6af07
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b712cb1473384d4dfc1a114255b69e5fd68a0f3e)
---
 pkgs/by-name/bs/bs-manager/package.nix | 95 ++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/bs/bs-manager/package.nix

diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
new file mode 100644
index 000000000000..bedf992d0b23
--- /dev/null
+++ b/pkgs/by-name/bs/bs-manager/package.nix
@@ -0,0 +1,95 @@
+{
+  asar,
+  autoPatchelfHook,
+  dpkg,
+  electron,
+  fetchurl,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  openssl,
+  stdenv,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bs-manager";
+  version = "1.5.2";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://github.com/Zagrios/bs-manager/releases/download/v1.5.2/bs-manager_1.5.2_amd64.deb";
+        hash = "sha256-rNqnEez56t4TPIKhljC0HEams2xhj6nB3CGW0CuQBKQ=";
+      }
+    else
+      throw "BSManager is not available for your platform";
+
+  # TODO: Package BSManager's fork of DepotDownloader and replace vendored binary at $out/opt/BSManager/resources/assets/scripts/DepotDownloader
+  # See https://github.com/Iluhadesu/DepotDownloader
+
+  nativeBuildInputs = [
+    asar
+    autoPatchelfHook # for vendored DepotDownloader
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc
+    zlib
+  ];
+
+  # DepotDownloader dlopen()s libssl
+  runtimeDependencies = [
+    (lib.getLib openssl)
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/BSManager
+    cp -r opt/BSManager/{locales,resources} $out/opt/BSManager
+    cp -Tr usr/ $out
+
+    # Some assets aren't included in the asar bundle. BSManager relies on
+    # process.resourcesPath to load some of these assets which we have to patch later
+    asar extract $out/opt/BSManager/resources/app.asar $out/opt/BSManager/resources
+    rm $out/opt/BSManager/resources/app.asar
+
+    # Update desktop Exec entry
+    substituteInPlace $out/share/applications/bs-manager.desktop \
+      --replace-fail Exec=/opt/BSManager/bs-manager Exec=bs-manager
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe electron} $out/bin/bs-manager \
+      --add-flags $out/opt/BSManager/resources \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    substituteInPlace "$out/opt/BSManager/resources/dist/main/main.js" \
+      --replace-fail "process.resourcesPath" "'$out/opt/BSManager/resources'"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/Zagrios/bs-manager/blob/master/CHANGELOG.md";
+    description = "Your Beat Saber Assistant";
+    homepage = "https://github.com/Zagrios/bs-manager";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "bs-manager";
+    maintainers = with lib.maintainers; [
+      mistyttm
+      Scrumplex
+    ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
