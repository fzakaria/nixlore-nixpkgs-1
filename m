From: "wattmto" <dev@wattmto.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chatgpt: 1.2025.014 -> 1.2025.057
Date: Wed, 05 Mar 2025 11:23:24 +0000
Message-ID: <387273.patch.72482476c105@nixpkgs.nixlore.dev>
In-Reply-To: <387273@nixpkgs.nixlore.dev>
References: <387273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387273/commits/72482476c105e58e518f1e90831afc69c64000b6
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatgpt/source.nix | 6 +++---
 pkgs/by-name/ch/chatgpt/update.sh  | 5 ++---
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/source.nix b/pkgs/by-name/ch/chatgpt/source.nix
index e4d400134ddf..fd12c3680b26 100644
--- a/pkgs/by-name/ch/chatgpt/source.nix
+++ b/pkgs/by-name/ch/chatgpt/source.nix
@@ -1,7 +1,7 @@
 {
-  version = "1.2025.014";
+  version = "1.2025.057";
   src = {
-    url = "https://persistent.oaistatic.com/sidekick/public/ChatGPT_Desktop_public_1.2025.014_1737150122.dmg";
-    hash = "sha256-NxCkrsPaptYNTZ+urkJqYeC4a0nGaEOFO/7SQL1Jmpc=";
+    url = "https://persistent.oaistatic.com/sidekick/public/ChatGPT_Desktop_public_1.2025.057_1741115522.dmg";
+    hash = "sha256-aVPBYPr1tMRBEvKgooVIzgiqClCIN8tWERjIcgP0UUk=";
   };
 }
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 2b690a483d60..03b9176ed146 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -10,15 +10,14 @@ DOWNLOAD_URL=$(echo "$XML_DATA" | xmllint --xpath 'string(//item[1]/enclosure/@u
 
 HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix hash convert --hash-algo sha256)
 
-NIXPKGS_CHATGPT_PATH="$(cd $(dirname ${BASH_SOURCE[0]}) && pwd)"
-SOURCE_NIX="${NIXPKGS_CHATGPT_PATH}"/source.nix
+SOURCE_NIX="$(dirname ${BASH_SOURCE[0]})/source.nix"
 
 cat > "${SOURCE_NIX}" << _EOF_
 {
   version = "$LATEST_VERSION";
   src = {
     url = "$DOWNLOAD_URL";
-    sha256 = "$HASH";
+    hash = "$HASH";
   };
 }
 _EOF_
