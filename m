From: "lactose" <lactose@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcursor-pro: init at 2.0.2
Date: Fri, 16 Aug 2024 19:07:36 +0000
Message-ID: <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
In-Reply-To: <335188@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188/commits/4807bfbff5c4d7819cd701ce25b9e54ca46920f1
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcursor-pro/package.nix | 54 +++++++++++++++++++++++++
 pkgs/by-name/xc/xcursor-pro/sources.nix | 15 +++++++
 pkgs/by-name/xc/xcursor-pro/update.sh   | 36 +++++++++++++++++
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/xc/xcursor-pro/package.nix
 create mode 100644 pkgs/by-name/xc/xcursor-pro/sources.nix
 create mode 100755 pkgs/by-name/xc/xcursor-pro/update.sh

diff --git a/pkgs/by-name/xc/xcursor-pro/package.nix b/pkgs/by-name/xc/xcursor-pro/package.nix
new file mode 100644
index 000000000000..b14879d067ac
--- /dev/null
+++ b/pkgs/by-name/xc/xcursor-pro/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  variants ? [ ],
+}:
+
+let
+  sources = import ./sources.nix;
+  knownVariants = builtins.attrNames sources;
+  selectedVariants =
+    if (variants == [ ]) then
+      knownVariants
+    else
+      let
+        unknownVariants = lib.subtractLists knownVariants variants;
+      in
+      if (unknownVariants != [ ]) then
+        throw "Unknown variant(s): ${lib.concatStringsSep unknownVariants}"
+      else
+        variants;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xcursor-pro";
+  version = "2.0.2";
+  srcs = map (variant: fetchurl { inherit (sources.${variant}) url sha256; }) selectedVariants;
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    for theme in XCursor-Pro-{${lib.concatStringsSep "," selectedVariants}}; do
+      mkdir -p $out/share/icons/$theme/cursors
+      cp -a $theme/cursors/* $out/share/icons/$theme/cursors/
+      install -m644 $theme/index.theme $out/share/icons/$theme/index.theme
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    homepage = "https://github.com/ful1e5/XCursor-pro";
+    description = "Modern XCursors";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      lactose
+      midirhee12
+    ];
+  };
+})
diff --git a/pkgs/by-name/xc/xcursor-pro/sources.nix b/pkgs/by-name/xc/xcursor-pro/sources.nix
new file mode 100644
index 000000000000..b49556869467
--- /dev/null
+++ b/pkgs/by-name/xc/xcursor-pro/sources.nix
@@ -0,0 +1,15 @@
+{
+  Dark = {
+    url = "https://github.com/ful1e5/XCursor-pro/releases/download/v2.0.2/XCursor-Pro-Dark.tar.xz";
+    sha256 = "12r7b2wygasl5yk0k5m6b640q4b23k072myzpz8s5jkyvnp3p84n";
+  };
+  Light = {
+    url = "https://github.com/ful1e5/XCursor-pro/releases/download/v2.0.2/XCursor-Pro-Light.tar.xz";
+    sha256 = "19vddq8ajdxxzl3fnvac7p4lmb2hvyszpl25f5nmpm84xwp1kdla";
+  };
+  Red = {
+    url = "https://github.com/ful1e5/XCursor-pro/releases/download/v2.0.2/XCursor-Pro-Red.tar.xz";
+    sha256 = "00rhqmcfczy3nvk95rgy22mi6yqpp7ggbxck1z0ay2qv6cfics9m";
+  };
+}
+# old version was 2.0.1
diff --git a/pkgs/by-name/xc/xcursor-pro/update.sh b/pkgs/by-name/xc/xcursor-pro/update.sh
new file mode 100755
index 000000000000..5b720f4ffc9a
--- /dev/null
+++ b/pkgs/by-name/xc/xcursor-pro/update.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p nix-prefetch jq
+
+latest_release=$(curl --silent https://api.github.com/repos/ful1e5/XCursor-pro/releases/latest)
+version=$(jq -r '.tag_name' <<<"$latest_release")
+version="${version#*v}"
+
+dirname="$(dirname "$0")"
+if [ "$UPDATE_NIX_OLD_VERSION" = "$version" ]; then
+    printf 'No new version available, current: %s\n' $version
+    exit 0
+else
+    printf 'Updated to version %s\n' $version
+    sed -i "s/version = \"$UPDATE_NIX_OLD_VERSION\"/version = \"$version\"/" "$dirname/package.nix"
+fi
+
+printf '{\n' > "$dirname/sources.nix"
+
+while
+  read -r name
+  read -r url
+do
+    variant="${name#*-*-}"
+    variant="${variant%%.*}"
+
+    {
+        printf '  %s = {\n' "$variant"
+        printf '    url = \"%s\";\n' "$url"
+        printf '    sha256 = \"%s\";\n' "$(nix-prefetch-url "$url")"
+        printf '  };\n'
+    } >> "$dirname/sources.nix"
+done < <(jq -r '.assets[] |
+                select(.name | endswith(".tar.xz") and (contains("all") | not)) |
+                .name, .browser_download_url' <<<"$latest_release")
+
+printf '}\n' >> "$dirname/sources.nix"
