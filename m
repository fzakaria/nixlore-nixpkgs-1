From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] Added debug shit and more libraries to runtime env for wrapper. Launcher runs on boot, but spawns aces child when the download completes. Game errors out with VK initialization. This *should* fix that.
Date: Sat, 11 Jan 2025 17:31:31 +0000
Message-ID: <372991.patch.c0fa14adc039@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/c0fa14adc039d4014f0dcbb7d6d17e0c7cb9239e
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 0bf31e074a23..9fa19069f428 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -14,6 +14,14 @@ let
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
     echo "Check for home directory, create if not present."
     export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
+    echo "DEBUG::: Print LD env variables prior to setting them."
+    echo $LD_LIBRARY_PATH
+    echo "DEBUG::: Print libPath inherited by drv on realization."
+    echo ${libPath}
+
+    echo "DEBUG::: Setting libPath for runtime enviroment.
+    export LD_LIBRARY_PATH="${libPath}:$LD_LIBRARY_PATH"
+    echo "DEBUG::: Print libPath: $LD_LIBRARY_PATH"
 
     if [ ! -d "$HOME/.aces64/War-Thunder-086d99e" ]; then
 
