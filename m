From: "iivusly" <52052910+iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: rename to whatsapp
Date: Mon, 07 Jul 2025 21:14:50 +0000
Message-ID: <423314.patch.370837cc7031@nixpkgs.nixlore.dev>
In-Reply-To: <423314@nixpkgs.nixlore.dev>
References: <423314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423314/commits/370837cc7031691075ad07184c6a167d5f93067d
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 58 --------------------
 pkgs/by-name/wh/whatsapp/package.nix         | 58 ++++++++++++++++++++
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 59 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/wh/whatsapp-for-mac/package.nix
 create mode 100644 pkgs/by-name/wh/whatsapp/package.nix

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
deleted file mode 100644
index 9e59bd17f557..000000000000
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  fetchzip,
-  stdenvNoCC,
-  writeShellApplication,
-  curl,
-  xmlstarlet,
-  common-updater-scripts,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "whatsapp-for-mac";
-  version = "2.26.31.27";
-
-  src = fetchzip {
-    extension = "zip";
-    name = "WhatsApp.app";
-    url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=master";
-    hash = "sha256-bB4RVqk+v5QdsOvgTc4hA6EF/s1KIBnrL+HXwsm89/c=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/Applications"
-    cp -r *.app "$out/Applications"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "whatsapp-update-script";
-    runtimeInputs = [
-      curl
-      xmlstarlet
-      common-updater-scripts
-    ];
-    text = ''
-      url=$(curl --silent "https://web.whatsapp.com/desktop/mac_native/updates/?branch=master&configuration=Release")
-      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
-      update-source-version whatsapp-for-mac "$version" --file=./pkgs/by-name/wh/whatsapp-for-mac/package.nix
-    '';
-  });
-
-  meta = {
-    description = "Native desktop client for WhatsApp";
-    homepage = "https://www.whatsapp.com/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ iivusly ];
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/wh/whatsapp/package.nix b/pkgs/by-name/wh/whatsapp/package.nix
new file mode 100644
index 000000000000..e6f8092cab19
--- /dev/null
+++ b/pkgs/by-name/wh/whatsapp/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+  writeShellApplication,
+  curl,
+  xmlstarlet,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "whatsapp";
+  version = "2.26.31.27";
+
+  src = fetchzip {
+    extension = "zip";
+    name = "WhatsApp.app";
+    url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=master";
+    hash = "sha256-bB4RVqk+v5QdsOvgTc4hA6EF/s1KIBnrL+HXwsm89/c=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -r *.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "whatsapp-update-script";
+    runtimeInputs = [
+      curl
+      xmlstarlet
+      common-updater-scripts
+    ];
+    text = ''
+      url=$(curl --silent "https://web.whatsapp.com/desktop/mac_native/updates/?branch=master&configuration=Release")
+      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
+      update-source-version whatsapp "$version" --file=./pkgs/by-name/wh/whatsapp/package.nix
+    '';
+  });
+
+  meta = {
+    description = "Native desktop client for WhatsApp";
+    homepage = "https://www.whatsapp.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ iivusly ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a086ec1d5fc9..c7b39112a5c5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2573,6 +2573,7 @@ mapAliases {
   welkin = throw "welkin was removed as it is unmaintained upstream"; # Added 2026-01-01
   whalebird = throw "'whalebird' has been removed because it was using an EOL electron version"; # Added 2026-03-20
   whatsapp-for-linux = throw "'whatsapp-for-linux' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Converted to throw 2025-10-27
+  whatsapp-for-mac = whatsapp; # Added 2025-07-07
   whisper = throw "'whisper' was removed as it is unmaintained upstream and vendored insecure outdated libraries"; # Added 2026-05-01
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
