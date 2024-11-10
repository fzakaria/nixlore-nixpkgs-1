From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] yarn-config-hook: use $TMP instead of /tmp
Date: Sun, 10 Nov 2024 19:53:11 +0000
Message-ID: <355053.patch.6eac70d6f377@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053/commits/6eac70d6f37743b246ba3fdcaef2d08d1ccb97e0
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$TMP should be univsal for all derivations and should
work on darwin as well, if it ever switches to another
build-dir (e.g. /nix/)

see https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1849847398

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
index 7d8c70d27008..c2ee0972d156 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
@@ -2,8 +2,8 @@ yarnConfigHook(){
     echo "Executing yarnConfigHook"
 
     # Use a constant HOME directory
-    mkdir -p /tmp/home
-    export HOME=/tmp/home
+    mkdir -p "$TMP/home"
+    export HOME="$TMP/home"
     if [[ -n "$yarnOfflineCache" ]]; then
         offlineCache="$yarnOfflineCache"
     fi
