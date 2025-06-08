From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] woodpecker: make update script less noisy
Date: Sun, 08 Jun 2025 00:59:38 +0000
Message-ID: <414888.patch.bf361c304a45@nixpkgs.nixlore.dev>
In-Reply-To: <414888@nixpkgs.nixlore.dev>
References: <414888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414888/commits/bf361c304a45f9e76a15c81cc6cc42ad3fff02b8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/woodpecker/update.sh         | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/update.sh b/pkgs/development/tools/continuous-integration/woodpecker/update.sh
index 4ee52f9aded2..a52906ac8c98 100755
--- a/pkgs/development/tools/continuous-integration/woodpecker/update.sh
+++ b/pkgs/development/tools/continuous-integration/woodpecker/update.sh
@@ -13,15 +13,13 @@ if [[ $# -gt 1 || $1 == -* ]]; then
     exit 1
 fi
 
-set -x
-
 cd "$(dirname "$0")"
 version="$1"
 
 set -euo pipefail
 
 if [ -z "$version" ]; then
-    version="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/woodpecker-ci/woodpecker/releases?per_page=1" | jq -r '.[0].tag_name')"
+    version="$(wget -q -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/woodpecker-ci/woodpecker/releases?per_page=1" | jq -r '.[0].tag_name')"
 fi
 
 # strip leading "v"
