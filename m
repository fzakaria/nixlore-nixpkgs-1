From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] archaeology: init at 1.4
Date: Sun, 05 Jan 2025 23:39:37 +0000
Message-ID: <371294.patch.df1460a0891b@nixpkgs.nixlore.dev>
In-Reply-To: <371294@nixpkgs.nixlore.dev>
References: <371294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371294/commits/df1460a0891b878ebc8a400b39b49aee347cb754
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archaeology/package.nix | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ar/archaeology/package.nix

diff --git a/pkgs/by-name/ar/archaeology/package.nix b/pkgs/by-name/ar/archaeology/package.nix
new file mode 100644
index 000000000000..c2d9f29b849b
--- /dev/null
+++ b/pkgs/by-name/ar/archaeology/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  undmg,
+  versionCheckHook,
+  mrs-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "archaeology";
+  version = "1.4";
+
+  src = fetchurl {
+    url = "https://www.mothersruin.com/software/archives/Archaeology-${finalAttrs.version}.dmg";
+    hash = "sha256-3LIguYn2nGVMaWbHe+PlDZTMzgflGYcx6GSa+K9X/qg=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "Archaeology.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Archaeology.app" "$out/bin"
+    cp -R "." "$out/Applications/Archaeology.app"
+    ln -s "../Applications/Archaeology.app/Contents/MacOS/trowel" "$out/bin"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript.command = [
+    (lib.getExe mrs-update-script)
+    "Archaeology"
+    ./package.nix
+  ];
+
+  meta = {
+    description = "Tool for digging into binary files on macOS";
+    homepage = "https://www.mothersruin.com/software/Archaeology/";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [ andre4ik3 ];
+    mainProgram = "trowel";
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
