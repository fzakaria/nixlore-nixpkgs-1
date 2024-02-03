From: "Jeff Zellner" <jeffz@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix jetbrains-remote-dev plugin patch
Date: Sat, 03 Feb 2024 18:51:30 +0000
Message-ID: <286126.patch.416cb8f9a9d9@nixpkgs.nixlore.dev>
In-Reply-To: <286126@nixpkgs.nixlore.dev>
References: <286126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286126/commits/416cb8f9a9d9196fe8fe2195c02753e771fce996
X-GitHub-Login: sofuture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/patches/jetbrains-remote-dev.patch     | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
index e525512fe495..f567795b4c64 100644
--- a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
+++ b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
@@ -1,17 +1,17 @@
 --- a/plugins/remote-dev-server/bin/launcher.sh
 +++ b/plugins/remote-dev-server/bin/launcher.sh
-@@ -327,6 +327,8 @@
+@@ -366,6 +366,8 @@
    REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS=1
  fi
- 
+
 +REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS=0
 +
  if [ $REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS -eq 1 ]; then
    SELFCONTAINED_LIBS="$REMOTE_DEV_SERVER_DIR/selfcontained/lib"
    if [ ! -d "$SELFCONTAINED_LIBS" ]; then
-@@ -568,3 +570,5 @@
-     "$LAUNCHER" "$STARTER_COMMAND" "$PROJECT_PATH" "$@"
-     ;;
- esac
+@@ -596,3 +598,5 @@
+     "$LAUNCHER" "$STARTER_COMMAND" "$@"
+   fi
+ fi
 +
 +unset REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS
