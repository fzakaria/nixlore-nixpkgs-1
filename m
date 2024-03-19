From: "panda2134" <me@panda2134.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] revert some patches
Date: Tue, 19 Mar 2024 16:35:55 +0000
Message-ID: <297216.patch.3c221713958a@nixpkgs.nixlore.dev>
In-Reply-To: <297216@nixpkgs.nixlore.dev>
References: <297216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297216/commits/3c221713958a19f043ca8c6c6f36d7ea33b623f6
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/patches/jetbrains-remote-dev.patch     | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
index 212250d80ecf..4591450fe5a9 100644
--- a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
+++ b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
@@ -13,18 +13,6 @@
    FONTS_CONFIGURATION_BASE_PATH="$REMOTE_DEV_SERVER_DIR/selfcontained/fontconfig"
    if [ ! -d "$FONTS_CONFIGURATION_BASE_PATH" ]; then
      echo "ERROR! Unable to locate font configuration source directory in self-contained distribution: '$FONTS_CONFIGURATION_BASE_PATH'." 1>&2
-@@ -350,7 +351,10 @@
- fi
-
- # -------------------------------------------------------------------------------------
- # Patch JBR to make self-contained JVM (requires nothing from host system except glibc)
-+#
-+# Patch for nixpkgs: due to the model of nix, this should not be allowed.
- # -------------------------------------------------------------------------------------
-+
- if [ -n "${REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS:-}" ]; then
-   # already set by environment
-   echo "\$REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS=$REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS"
 @@ -366,7 +370,9 @@
  else
    REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS=1
