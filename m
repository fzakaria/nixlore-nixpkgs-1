From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing-macos: init at 1.29.2-2
Date: Fri, 09 May 2025 01:19:05 +0000
Message-ID: <405434.patch.7507c4643dcc@nixpkgs.nixlore.dev>
In-Reply-To: <405434@nixpkgs.nixlore.dev>
References: <405434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405434/commits/7507c4643dcc8ae8c90a2bf0cf9447c82b070e09
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthing-macos/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sy/syncthing-macos/package.nix

diff --git a/pkgs/by-name/sy/syncthing-macos/package.nix b/pkgs/by-name/sy/syncthing-macos/package.nix
new file mode 100644
index 000000000000..ab2146fcf58a
--- /dev/null
+++ b/pkgs/by-name/sy/syncthing-macos/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  undmg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "syncthing-macos";
+  version = "1.29.2-2";
+
+  src = fetchurl {
+    url = "https://github.com/syncthing/syncthing-macos/releases/download/v${finalAttrs.version}/Syncthing-${finalAttrs.version}.dmg";
+    hash = "sha256-KbUpc2gymxkhkpSvIpy2fF3xAKsDqHHwlfUB8BF8+Sc=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "Syncthing.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/${finalAttrs.sourceRoot}
+    cp -R . $out/Applications/${finalAttrs.sourceRoot}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Official frugal and native macOS Syncthing application bundle";
+    homepage = "https://github.com/syncthing/syncthing-macos";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Enzime ];
+    hydraPlatforms = [ ]; # no building required
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
