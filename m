From: "wattmto" <dev@wattmto.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chatgpt: Fix update script
Date: Wed, 05 Mar 2025 11:23:23 +0000
Message-ID: <387273.patch.2d74a2e00947@nixpkgs.nixlore.dev>
In-Reply-To: <387273@nixpkgs.nixlore.dev>
References: <387273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387273/commits/2d74a2e00947627987ff0842a781f76174960250
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatgpt/update.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 732c9ff8f6ee..2b690a483d60 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -10,10 +10,13 @@ DOWNLOAD_URL=$(echo "$XML_DATA" | xmllint --xpath 'string(//item[1]/enclosure/@u
 
 HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix hash convert --hash-algo sha256)
 
-cat > source.nix << _EOF_
+NIXPKGS_CHATGPT_PATH="$(cd $(dirname ${BASH_SOURCE[0]}) && pwd)"
+SOURCE_NIX="${NIXPKGS_CHATGPT_PATH}"/source.nix
+
+cat > "${SOURCE_NIX}" << _EOF_
 {
   version = "$LATEST_VERSION";
-  src = fetchurl {
+  src = {
     url = "$DOWNLOAD_URL";
     sha256 = "$HASH";
   };
