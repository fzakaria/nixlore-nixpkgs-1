From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phoenix: init at 2025.02.21.1
Date: Sat, 08 Feb 2025 16:35:38 +0000
Message-ID: <380398.patch.7dfb264fa27f@nixpkgs.nixlore.dev>
In-Reply-To: <380398@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398/commits/7dfb264fa27ff441eea39741d49818ad2a5a67c5
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Phoenix is a suite of configurations & advanced modifications for
 Mozilla Firefox with a focus on privacy, security, freedom, & usability.
 https://phoenix.celenity.dev/
---
 pkgs/by-name/ph/phoenix/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ph/phoenix/package.nix

diff --git a/pkgs/by-name/ph/phoenix/package.nix b/pkgs/by-name/ph/phoenix/package.nix
new file mode 100644
index 000000000000..36887235c08b
--- /dev/null
+++ b/pkgs/by-name/ph/phoenix/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  stdenvNoCC,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "phoenix";
+  version = "2025.02.21.1";
+
+  src =
+    if stdenv.isDarwin then
+      fetchzip {
+        url = "https://codeberg.org/celenity/Phoenix/raw/tag/${finalAttrs.version}/archives/phoenix-osx.zip";
+        hash = "sha256-OwQu5f19QDNVEM4y630vsPL43D3TU9Utlt592ADmJ7M=";
+        stripRoot = false;
+      }
+    else
+      fetchzip {
+        url = "https://codeberg.org/celenity/Phoenix/raw/tag/${finalAttrs.version}/archives/phoenix.zip";
+        hash = "sha256-YFziMQiw0xAcMfjHQacz42zYDg9OihordfD7kRqYgPo=";
+        stripRoot = false;
+        # general.config.filename is hard-coded to mozilla.cfg in wrapFirefox, so removing this setting:
+        postFetch = ''
+          sed -i '/general.config.filename/d' $out/prefs/phoenix-desktop.js
+        '';
+      };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    ${
+      if stdenv.isDarwin then
+        ''
+          cp $src/macos/* $out/
+          cp -r $src/configs/macos $out/configs
+          cp -r $src/userjs/macos $out/userjs
+        ''
+      else
+        ''
+          cp -r $src/policies.json $src/phoenix.cfg $src/prefs $src/configs $out/
+          cp -r $src/userjs/linux $out/userjs
+        ''
+    }
+    install -Dm644 $src/COPYING $out/share/doc/phoenix/COPYING
+    install -Dm644 $src/README.md $out/share/doc/phoenix/README.md
+    install -Dm644 $src/userjs/README.md $out/share/doc/phoenix/userjs/README.md
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A suite of configurations & advanced modifications for Mozilla Firefox with a focus on privacy, security, freedom, & usability";
+    homepage = "https://phoenix.celenity.dev";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      jbgi
+    ];
+    platforms = lib.platforms.all;
+  };
+})
