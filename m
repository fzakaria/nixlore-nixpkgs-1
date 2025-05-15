From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geolite-legacy: add updateScript
Date: Thu, 15 May 2025 07:00:07 +0000
Message-ID: <407267.patch.b5ca9bcd757b@nixpkgs.nixlore.dev>
In-Reply-To: <407267@nixpkgs.nixlore.dev>
References: <407267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407267/commits/b5ca9bcd757b37879ac894811367197f1a7dfcda
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geolite-legacy/package.nix | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/ge/geolite-legacy/package.nix b/pkgs/by-name/ge/geolite-legacy/package.nix
index 6cbf620388d9..b0dedfb01c08 100644
--- a/pkgs/by-name/ge/geolite-legacy/package.nix
+++ b/pkgs/by-name/ge/geolite-legacy/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchzip,
   zstd,
+  writeShellApplication,
+  common-updater-scripts,
+  pcre2,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +33,28 @@ stdenv.mkDerivation rec {
     cp ${extra}/usr/share/GeoIP/*.dat $out/share/GeoIP
   '';
 
+  passthru = {
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-geolite-legacy";
+      runtimeInputs = [
+        common-updater-scripts
+        pcre2
+      ];
+      text = ''
+        url=https://archive.archlinux.org/packages/g/geoip-database/
+
+        version=$(list-directory-versions --pname geoip-database --url $url |
+                  pcre2grep -o1 '^(\d{8})-1-any\.pkg\.tar\.zst$' |
+                  sort -n |
+                  tail -1)
+
+        for key in geoip extra; do
+            update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" --source-key=$key --ignore-same-version
+        done
+      '';
+    });
+  };
+
   meta = {
     description = "GeoLite Legacy IP geolocation databases";
     homepage = "https://mailfud.org/geoip-legacy/";
