From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nox-assets: init at 2.0.0.20
Date: Sat, 02 Nov 2024 10:58:38 +0000
Message-ID: <353088.patch.5a25ee3300bb@nixpkgs.nixlore.dev>
In-Reply-To: <353088@nixpkgs.nixlore.dev>
References: <353088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353088/commits/5a25ee3300bb8ae6db40df84e1a19c3712cdb3c9
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nox-assets/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/no/nox-assets/package.nix

diff --git a/pkgs/by-name/no/nox-assets/package.nix b/pkgs/by-name/no/nox-assets/package.nix
new file mode 100644
index 000000000000..a3695779a6aa
--- /dev/null
+++ b/pkgs/by-name/no/nox-assets/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  requireFile,
+  gogUnpackHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nox-assets";
+  version = "2.0.0.20";
+
+  src = requireFile {
+    name = "setup_nox_${finalAttrs.version}.exe";
+    hash = "sha256-TbzPEzDb3cDAE0XbrReFnPy/bBEu0OWll0OFSRQKNwI=";
+    message = ''
+      In order to continue, you must first obtain a valid copy of Nox.
+
+      Please purchase the game on gog.com and download the Windows installer, or obtain it
+      from a physical copy.
+
+      Once you have the installer, please run either of the following commands and re-run the
+      installation:
+
+      Either
+        nix-store --add-fixed sha256 setup_nox_${finalAttrs.version}.exe
+      or
+        nix-prefetch-url --type sha256 file:///path/to/setup_nox_${finalAttrs.version}.exe
+    '';
+  };
+
+  nativeBuildInputs = [ gogUnpackHook ];
+
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -a app/. $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Assets for the game Nox";
+    homepage = "https://gog.com/game/nox";
+    license = with lib.licenses; [ unfree ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+})
