From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] telegram-mac-bin: fix updateScript
Date: Thu, 01 May 2025 08:30:39 +0000
Message-ID: <403243.patch.ebc1cd768869@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243/commits/ebc1cd768869edf024590202c8d201a67441c29f
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-mac-bin/package.nix | 29 +++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
index 88a3e004a432..530057eddef5 100644
--- a/pkgs/by-name/te/telegram-mac-bin/package.nix
+++ b/pkgs/by-name/te/telegram-mac-bin/package.nix
@@ -10,7 +10,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "13.4.0.283679";
   src = fetchzip {
     url = "https://osx.telegram.org/updates/Telegram-${finalAttrs.version}.app.zip";
-    hash = "FdgyhV8sQvEzmufeEmFZAIq1o0Pxn8GvjOIpR03jOmk=";
+    hash = "sha256-FdgyhV8sQvEzmufeEmFZAIq1o0Pxn8GvjOIpR03jOmk=";
   };
 
   strictDeps = true;
@@ -25,22 +25,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = writeScript "update-telegram-mac" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts libxml2
+passthru.updateScript = writeScript "update-telegram-mac" ''
+  #!/usr/bin/env nix-shell
+  #!nix-shell -i bash -p curl common-updater-scripts libxml2
 
-    xml_data=$(curl -s https://osx.telegram.org/updates/versions.xml)
+  set -euo pipefail
 
-    version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='version'])" -)
-    short_version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='shortVersionString'])" -)
-    url=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@url)" -)
+  xml_data=$(curl -fsSL https://osx.telegram.org/updates/versions.xml)
 
-    new_version="$short_version.$version"
-    sha256=$(nix-prefetch-url --unpack --name source $url)
-    new_sha=$(nix hash convert --to base64 sha256:$sha256)
+  version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='version'])" -)
+  short_version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='shortVersionString'])" -)
+  url=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@url)" -)
 
-    update-source-version ${finalAttrs.pname} $new_version $new_sha
-  '';
+  new_version="$short_version.$version"
+
+  hash=$(nix-prefetch-url --unpack --name source "$url")
+  sri_hash=$(nix hash to-sri --type sha256 "$hash")
+
+  update-source-version ${finalAttrs.pname} "$new_version" "$sri_hash"
+'';
 
   meta = {
     description = "Telegram for macOS";
