From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] _7zz: Fix updateScript without NIX_PATH
Date: Fri, 22 Nov 2024 02:59:45 +0000
Message-ID: <358045.patch.51495f999d8f@nixpkgs.nixlore.dev>
In-Reply-To: <358045@nixpkgs.nixlore.dev>
References: <358045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358045/commits/51495f999d8fe1abe5b762bda585dbf9e651f565
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updateScripts will run from Nixpkgs root.

(cherry picked from commit ee4d5eec355ecedb76af3cc4d6ebc5f951127b69)
---
 pkgs/tools/archivers/7zz/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/7zz/update.sh b/pkgs/tools/archivers/7zz/update.sh
index bc3179615d35..775a9e95149e 100755
--- a/pkgs/tools/archivers/7zz/update.sh
+++ b/pkgs/tools/archivers/7zz/update.sh
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl xq-xml nix-prefetch
+#! nix-shell -I nixpkgs=./. -i bash -p curl xq-xml nix-prefetch
 set -euo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
