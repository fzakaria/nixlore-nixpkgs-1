From: "Emre Cebi" <emre@cebi.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tunnelblick-bin: init at 10.0.3
Date: Fri, 11 Dec 2026 22:38:56 +0000
Message-ID: <601064.patch.5406e37d0b9b@nixpkgs.nixlore.dev>
In-Reply-To: <601064@nixpkgs.nixlore.dev>
References: <601064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601064/commits/5406e37d0b9b3085294819517a0329a60346a3d5
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tunnelblick-bin/package.nix | 44 +++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/tu/tunnelblick-bin/package.nix

diff --git a/pkgs/by-name/tu/tunnelblick-bin/package.nix b/pkgs/by-name/tu/tunnelblick-bin/package.nix
new file mode 100644
index 000000000000..a445bd997a97
--- /dev/null
+++ b/pkgs/by-name/tu/tunnelblick-bin/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  _7zz,
+  makeBinaryWrapper,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tunnelblick-bin";
+  version = "10.0.3";
+  build = "6610";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/Tunnelblick/Tunnelblick/releases/download/v${finalAttrs.version}/Tunnelblick_${finalAttrs.version}_build_${finalAttrs.build}.dmg";
+    hash = "sha256-i7Dzi0TGmmwKtKOVnWCR5dNoKvQBnpnEt5Iz/cTqfNw=";
+  };
+
+  nativeBuildInputs = [
+    _7zz
+    makeBinaryWrapper
+  ];
+  sourceRoot = "Tunnelblick";
+
+  dontFixup = true;
+
+  postInstall = ''
+    mkdir -p $out/Applications
+    mv Tunnelblick.app $out/Applications/
+    makeWrapper $out/Applications/Tunnelblick.app/Contents/MacOS/Tunnelblick $out/bin/tunnelblick
+  '';
+
+  meta = {
+    description = "Graphical user interface for OpenVPN on macOS";
+    homepage = "https://tunnelblick.net";
+    mainProgram = "tunnelblick";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.samemrecebi ];
+  };
+})
