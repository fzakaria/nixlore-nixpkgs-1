From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkle: init at 2.6.4
Date: Sat, 18 Jan 2025 12:12:11 +0000
Message-ID: <374790.patch.9fc2e3f9f6d7@nixpkgs.nixlore.dev>
In-Reply-To: <374790@nixpkgs.nixlore.dev>
References: <374790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374790/commits/9fc2e3f9f6d7b3fbafb8aa4199ca62b872674b59
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sp/sparkle/package.nix

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
new file mode 100644
index 000000000000..a67029bf3404
--- /dev/null
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sparkle";
+  version = "2.6.4";
+
+  src = fetchurl {
+    url = "https://github.com/sparkle-project/Sparkle/releases/download/${finalAttrs.version}/Sparkle-${finalAttrs.version}.tar.xz";
+    hash = "sha256-UGEqBgOKvJMfFgEdeQO4Mmo2LBB02rzLcYQEzo5YXws=";
+  };
+
+  sourceRoot = ".";
+
+  buildPhase = ''
+    mkdir -p "$out"/Applications
+
+    # Link sparkle-cli binary from sparkle.app
+    ln -s ../Applications/sparkle.app/Contents/MacOS/sparkle bin/sparkle
+
+    # Move "bin/old_dsa_scripts/sign_update" to "bin/sign_update_dsa"
+    mv bin/old_dsa_scripts/sign_update bin/sign_update_dsa
+    rm -rf bin/old_dsa_scripts
+
+    mv sparkle.app "Sparkle Test App.app" "$out"/Applications
+    mv Sparkle.framework bin "$out"
+  '';
+
+  meta = {
+    description = "Software update framework for macOS";
+    homepage = "https://sparkle-project.org/";
+    changelog = "https://github.com/sparkle-project/Sparkle/blob/${finalAttrs.version}/CHANGELOG";
+    platforms = lib.platforms.darwin;
+    license = with lib.licenses; [
+      mit # Sparkle itself
+      bsd2 # bsdiff and SUSignatureVerifier.m
+      zlib # ed25519
+    ];
+    mainProgram = "sparkle";
+    maintainers = with lib.maintainers; [ andre4ik3 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
