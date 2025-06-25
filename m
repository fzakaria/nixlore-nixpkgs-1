From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dia-browser: init at 0.38.0-65530
Date: Wed, 25 Jun 2025 22:40:34 +0000
Message-ID: <420060.patch.326d781235a2@nixpkgs.nixlore.dev>
In-Reply-To: <420060@nixpkgs.nixlore.dev>
References: <420060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420060/commits/326d781235a2370c147a3d9640cdf2a15f017ee2
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dia-browser/package.nix | 73 +++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/di/dia-browser/package.nix

diff --git a/pkgs/by-name/di/dia-browser/package.nix b/pkgs/by-name/di/dia-browser/package.nix
new file mode 100644
index 000000000000..e3e6860e8899
--- /dev/null
+++ b/pkgs/by-name/di/dia-browser/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  writeShellApplication,
+  cacert,
+  curl,
+  common-updater-scripts,
+  xmlstarlet,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dia-browser";
+  version = "0.38.0-65530";
+
+  src = fetchurl {
+    url = "https://releases.diabrowser.com/release/Dia-${finalAttrs.version}.zip";
+    hash = "sha256-+WthIiVUYpsEueE25zDc6BwHRcftSl8LkxzyAkx0TLM=";
+  };
+
+  # Preserve Notarization
+  dontFixup = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = "Dia.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Dia.app"
+    cp -R . "$out/Applications/Dia.app"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "dia-browser-update-script";
+    runtimeInputs = [
+      cacert
+      curl
+      common-updater-scripts
+      xmlstarlet
+    ];
+    text = ''
+      xml_content=$(curl -s "https://releases.diabrowser.com/BoostBrowser-updates.xml")
+      latest_build=$(echo "$xml_content" | xmlstarlet sel -N sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle" -t -v "//item[1]/sparkle:version" 2>/dev/null || echo "")
+      short_version=$(echo "$xml_content" | xmlstarlet sel -N sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle" -t -v "//item[1]/sparkle:shortVersionString" 2>/dev/null || echo "")
+      # Parse version from shortVersionString (format: "0.35.2 (64884)")
+      version_info=$(echo "$short_version" | sed -n 's/^\([0-9]*\.[0-9]*\.[0-9]*\) .*/\1/p' || echo "")
+
+      if [[ -z "$latest_build" || -z "$version_info" ]]; then
+        echo "Failed to extract version information from XML feed"
+        echo "Build: '$latest_build', Version: '$version_info'"
+        echo "Short version string: '$short_version'"
+        exit 1
+      fi
+      new_version="$version_info-$latest_build"
+
+      update-source-version dia-browser "$new_version"
+    '';
+  });
+
+  meta = {
+    description = "Dia the AI browser from The Browser Company";
+    homepage = "https://www.diabrowser.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ donteatoreo ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
