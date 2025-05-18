From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] code-cursor: use jq for update.sh
Date: Sun, 18 May 2025 05:53:34 +0000
Message-ID: <408257.patch.5aa3674a6194@nixpkgs.nixlore.dev>
In-Reply-To: <408257@nixpkgs.nixlore.dev>
References: <408257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408257/commits/5aa3674a6194922562409cedebf4a7c6c173c89a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/update.sh b/pkgs/by-name/co/code-cursor/update.sh
index e0ee1c274321..20e7abf12025 100755
--- a/pkgs/by-name/co/code-cursor/update.sh
+++ b/pkgs/by-name/co/code-cursor/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl yq coreutils common-updater-scripts
+#!nix-shell -i bash -p curl jq coreutils common-updater-scripts
 set -eu -o pipefail
 
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; code-cursor.version or (lib.getVersion code-cursor)" | tr -d '"')
