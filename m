From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] yourkit-java: restore `CONFIG_DIR`
Date: Sat, 30 Dec 2023 23:21:33 +0000
Message-ID: <277811.patch.104220d983be@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/104220d983be42b949d7520acbf7abb45fe9cf14
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/yourkit-java/forbid-desktop-item-creation        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation b/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation
index 4b5ba60c606b..df068b97d194 100644
--- a/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation
+++ b/pkgs/development/tools/yourkit-java/forbid-desktop-item-creation
@@ -1,8 +1,9 @@
-if [ ! -d $YS ]; then
-    mkdir -p $YS
+CONFIG_DIR=$YS/config
+if [ ! -d $CONFIG_DIR ]; then
+    mkdir -p $CONFIG_DIR
 fi
 
-REGISTRY=$YS/registry8.xml
+REGISTRY=$CONFIG_DIR/registry8.xml
 if [ ! -e $REGISTRY ]; then
     cat >$REGISTRY <<EOF
 <?xml version="1.0" encoding="UTF-8" standalone="no"?>
