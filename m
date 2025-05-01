From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] telegram-mac-bin: fmt
Date: Thu, 01 May 2025 08:30:40 +0000
Message-ID: <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243/commits/0dac369877046fa939c39fa9edc5fd1f61963877
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-mac-bin/package.nix | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
index 530057eddef5..28d9f2a1cddb 100644
--- a/pkgs/by-name/te/telegram-mac-bin/package.nix
+++ b/pkgs/by-name/te/telegram-mac-bin/package.nix
@@ -25,25 +25,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-passthru.updateScript = writeScript "update-telegram-mac" ''
-  #!/usr/bin/env nix-shell
-  #!nix-shell -i bash -p curl common-updater-scripts libxml2
+  passthru.updateScript = writeScript "update-telegram-mac" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts libxml2
 
-  set -euo pipefail
+    set -euo pipefail
 
-  xml_data=$(curl -fsSL https://osx.telegram.org/updates/versions.xml)
+    xml_data=$(curl -fsSL https://osx.telegram.org/updates/versions.xml)
 
-  version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='version'])" -)
-  short_version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='shortVersionString'])" -)
-  url=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@url)" -)
+    version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='version'])" -)
+    short_version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='shortVersionString'])" -)
+    url=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@url)" -)
 
-  new_version="$short_version.$version"
+    new_version="$short_version.$version"
 
-  hash=$(nix-prefetch-url --unpack --name source "$url")
-  sri_hash=$(nix hash to-sri --type sha256 "$hash")
+    hash=$(nix-prefetch-url --unpack --name source "$url")
+    sri_hash=$(nix hash to-sri --type sha256 "$hash")
 
-  update-source-version ${finalAttrs.pname} "$new_version" "$sri_hash"
-'';
+    update-source-version ${finalAttrs.pname} "$new_version" "$sri_hash"
+  '';
 
   meta = {
     description = "Telegram for macOS";
