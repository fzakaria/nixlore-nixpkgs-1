From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dove: init at 2025.02.21.1
Date: Sat, 08 Feb 2025 16:35:39 +0000
Message-ID: <380398.patch.4cc6935210a5@nixpkgs.nixlore.dev>
In-Reply-To: <380398@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398/commits/4cc6935210a52d2691089bd27bddd96b041b848e
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Dove is a suite of configurations & advanced modifications for Mozilla Thunderbird,
 designed to put the user first - with a focus on privacy, security, freedom, & usability.
 https://dove.celenity.dev
---
 pkgs/by-name/do/dove/package.nix | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/do/dove/package.nix

diff --git a/pkgs/by-name/do/dove/package.nix b/pkgs/by-name/do/dove/package.nix
new file mode 100644
index 000000000000..59fe8696e9ac
--- /dev/null
+++ b/pkgs/by-name/do/dove/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  stdenvNoCC,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dove";
+  version = "2025.02.21.1";
+
+  src =
+    if stdenv.isDarwin then
+      fetchzip {
+        url = "https://codeberg.org/celenity/Dove/raw/tag/${finalAttrs.version}/archives/dove-osx.zip";
+        hash = "sha256-kgboCDCQjVqJaGWNffTjuuMWjZH1xucWic2R9CLrjx0=";
+        stripRoot = false;
+      }
+    else
+      fetchzip {
+        url = "https://codeberg.org/celenity/Dove/raw/tag/${finalAttrs.version}/archives/dove.zip";
+        hash = "sha256-wlFC9TMlMqMYCTFSiJ0JUUKi3hd6vRcNRovkAh3BSps=";
+        stripRoot = false;
+        # general.config.filename is hard-coded to mozilla.cfg in wrapFirefox, so removing this setting:
+        postFetch = ''
+          sed -i '/general.config.filename/d' $out/prefs/dove.js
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
+        ''
+      else
+        ''
+          cp -r $src/policies.json $src/dove.cfg $src/prefs $out/
+        ''
+    }
+    install -Dm644 $src/README.md $out/share/doc/dove/README.md
+    install -Dm644 $src/COPYING $out/share/doc/dove/COPYING
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A suite of configurations & advanced modifications for Mozilla Thunderbird with a focus on privacy, security, freedom, & usability";
+    homepage = "https://dove.celenity.dev/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      jbgi
+    ];
+    platforms = lib.platforms.all;
+  };
+})
