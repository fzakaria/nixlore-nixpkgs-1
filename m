From: "angel" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beekeeper-studio: add darwin support
Date: Sun, 15 Jun 2025 04:39:38 +0000
Message-ID: <416866.patch.8a9e00572bca@nixpkgs.nixlore.dev>
In-Reply-To: <416866@nixpkgs.nixlore.dev>
References: <416866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416866/commits/8a9e00572bcad98ff0cde217d73f772eaa665ac9
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beekeeper-studio/package.nix | 53 ++++++++++++++------
 pkgs/by-name/be/beekeeper-studio/update.sh   | 12 ++---
 2 files changed, 45 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index c21babfdcb15..a5c329d6cbe5 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -3,8 +3,10 @@
   stdenv,
   fetchurl,
   dpkg,
+  unzip,
   autoPatchelfHook,
   makeWrapper,
+  runtimeShell,
   glibc,
   gcc,
   glib,
@@ -36,26 +38,32 @@ stdenv.mkDerivation (finalAttrs: {
   src =
     let
       selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
-      arch = selectSystem {
-        x86_64-linux = "amd64";
-        aarch64-linux = "arm64";
+      asset = selectSystem {
+        x86_64-linux = "beekeeper-studio_${finalAttrs.version}_amd64.deb";
+        aarch64-linux = "beekeeper-studio_${finalAttrs.version}_arm64.deb";
+        x86_64-darwin = "Beekeeper-Studio-${finalAttrs.version}-mac.zip";
+        aarch64-darwin = "Beekeeper-Studio-${finalAttrs.version}-arm64-mac.zip";
       };
     in
     fetchurl {
-      url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${finalAttrs.version}/beekeeper-studio_${finalAttrs.version}_${arch}.deb";
+      url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${finalAttrs.version}/${asset}";
       hash = selectSystem {
         x86_64-linux = "sha256-JSgZ/rDR3d2aKWuclE9tB5538fcMSShjx9gkzkp/7GA=";
         aarch64-linux = "sha256-RsBw4jXcTA2WS1eMleAdljdw8ur0kf2WoQW3dNol2FA=";
+        x86_64-darwin = "sha256-jeduEmtBET/sFMnTJrtgQixXfJdwePBFjDzdOH0l/Zc=";
+        aarch64-darwin = "sha256-s+1asaVaVLDlkanp93u/qMdbq5Kde7/fFdzfJ+O6H9E=";
       };
     };
 
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    makeWrapper
-  ];
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      dpkg
+      autoPatchelfHook
+      makeWrapper
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ unzip ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     (lib.getLib stdenv.cc.cc)
     xorg.libX11
     xorg.libXcomposite
@@ -86,11 +94,12 @@ stdenv.mkDerivation (finalAttrs: {
     krb5
   ];
 
-  runtimeDependencies = map lib.getLib [ systemd ];
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (lib.getLib systemd);
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     cp -r usr $out
     substituteInPlace $out/share/applications/beekeeper-studio.desktop \
       --replace-fail '"/opt/Beekeeper Studio/beekeeper-studio"' "beekeeper-studio"
@@ -98,11 +107,24 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r opt/"Beekeeper Studio" $out/opt/beekeeper-studio
     makeWrapper $out/opt/beekeeper-studio/beekeeper-studio-bin $out/bin/beekeeper-studio \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -R . "$out/Applications/Beekeeper Studio.app"
+    # Create a launcher script to run from the command line
+    cat > "$out/bin/beekeeper-studio" << EOF
+    #!${runtimeShell}
+    open -na "$out/Applications/Beekeeper Studio.app" --args "\$@"
+    EOF
+    chmod +x "$out/bin/beekeeper-studio"
+  ''
+  + ''
     runHook postInstall
   '';
 
-  preFixup = ''
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-needed libGL.so.1 \
       --add-needed libEGL.so.1 \
       --add-rpath ${
@@ -124,10 +146,13 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       milogert
       alexnortung
+      iamanaws
     ];
     platforms = [
       "aarch64-linux"
       "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
     ];
     knownVulnerabilities = [ "Electron version 31 is EOL" ];
   };
diff --git a/pkgs/by-name/be/beekeeper-studio/update.sh b/pkgs/by-name/be/beekeeper-studio/update.sh
index cc6f15fb95c0..368a520ec24f 100755
--- a/pkgs/by-name/be/beekeeper-studio/update.sh
+++ b/pkgs/by-name/be/beekeeper-studio/update.sh
@@ -3,11 +3,8 @@
 
 set -eou pipefail
 
-PACKAGE_DIR=$(realpath $(dirname $0))
-
 latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/beekeeper-studio/beekeeper-studio/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
-
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; beekeeper-studio.version or (lib.getVersion beekeeper-studio)" | tr -d '"')
+currentVersion=$(nix eval --raw -f . beekeeper-studio.version)
 
 if [[ "$currentVersion" == "$latestVersion" ]]; then
     echo "package is up-to-date: $currentVersion"
@@ -16,5 +13,8 @@ fi
 
 nix-update beekeeper-studio --version "$latestVersion" || true
 
-hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url "$(nix eval -f . --raw beekeeper-studio.src.url --system aarch64-linux)"))
-update-source-version beekeeper-studio $latestVersion $hash --system=aarch64-linux --ignore-same-version
+systems=$(nix eval --json -f . beekeeper-studio.meta.platforms | jq --raw-output '.[]')
+for system in $systems; do
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . beekeeper-studio.src.url --system "$system")))
+    update-source-version beekeeper-studio $latestVersion $hash --system=$system --ignore-same-version --ignore-same-hash
+done
