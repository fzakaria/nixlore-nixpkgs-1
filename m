From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] ngrok: use BASH_SOURCE in update.sh
Date: Sun, 21 Jul 2024 12:29:50 +0000
Message-ID: <328897.patch.020d9ed54321@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/020d9ed54321ceb55b7d3fab7dfd3038404d8c90
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/update.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index c45bb1d3bdc4..60649faf05cb 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -3,6 +3,8 @@
 
 set -eu -o pipefail
 
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
 get_download_info() {
     xh --json \
         https://update.equinox.io/check \
@@ -29,4 +31,4 @@ get_download_info() {
     get_download_info darwin amd64
     get_download_info darwin arm64
 ) | jq --slurp 'map ({ (.sys): . }) | add' \
-    >pkgs/by-name/ng/ngrok/versions.json
+    >versions.json
