From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashspace: init at 2.3.29
Date: Fri, 14 Feb 2025 15:47:30 +0000
Message-ID: <382081.patch.c26bf39dfb47@nixpkgs.nixlore.dev>
In-Reply-To: <382081@nixpkgs.nixlore.dev>
References: <382081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382081/commits/c26bf39dfb47babb92525c326ee70e93357c3cde
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashspace/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fl/flashspace/package.nix

diff --git a/pkgs/by-name/fl/flashspace/package.nix b/pkgs/by-name/fl/flashspace/package.nix
new file mode 100644
index 000000000000..518eeeb1d39a
--- /dev/null
+++ b/pkgs/by-name/fl/flashspace/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchzip,
+  gitUpdater,
+  lib,
+  stdenv,
+  nix-update-script,
+}:
+
+let
+  version = "2.3.29";
+in
+stdenv.mkDerivation {
+  pname = "flashspace";
+
+  inherit version;
+
+  src = fetchzip {
+    url = "https://github.com/wojciech-kulik/FlashSpace/releases/download/v${version}/FlashSpace.app.zip";
+    hash = "sha256-aBqlxIPPhx5GwNowf172Ko10g8RXnN7nIJaD3Zh4TPg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications/FlashSpace.app $out/bin
+    mv Contents $out/Applications/FlashSpace.app
+    ln -s ../Applications/Flashspace.app/Contents/Resources/flashspace $out/bin/flashspace
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    license = lib.licenses.mit;
+    homepage = "https://github.com/wojciech-kulik/FlashSpace";
+    changelog = "https://github.com/wojciech-kulik/FlashSpace/releases/tag/v${version}";
+    description = "Blazingly fast virtual workspace manager for macOS";
+    platforms = lib.platforms.darwin;
+    maintainers = [ lib.maintainers.marcusramberg ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
