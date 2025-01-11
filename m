From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] s
Date: Sat, 11 Jan 2025 17:31:10 +0000
Message-ID: <372991.patch.89e378ae6344@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/89e378ae6344146e42dbf1ed4ece069730dd87cd
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 3c5474a6dd8d..e3888863768a 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,7 +7,12 @@ let
 
   text = ''
     #!/bin/bash
-    export "STORE_PATH"="dirname $(dirname $(dirname "$(readlink -f "$(which launcher)")")")")"
+
+    get_store_path() \
+    {echo $(dirname "$(dirname "$(dirname "$(readlink -f "$(which launcher)")")")"""}
+    export STORE_PATH=$(get_store_path)
+
+
     echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
     echo "Check for home directory, create if not present."
