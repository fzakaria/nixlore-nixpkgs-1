From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: allow using a different vmopts file in remote-dev-server
Date: Sat, 09 Mar 2024 15:04:09 +0000
Message-ID: <294515.patch.7f721da9421e@nixpkgs.nixlore.dev>
In-Reply-To: <294515@nixpkgs.nixlore.dev>
References: <294515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294515/commits/7f721da9421eb89c6a924c5eea4ee8a0fe401293
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/bin/linux.nix           |  3 +++
 .../patches/jetbrains-remote-vmopts.patch     | 22 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jetbrains-remote-vmopts.patch

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index ca70c4e4cec5..4164a4aead2a 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -70,6 +70,9 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
 
     if [ -d "plugins/remote-dev-server" ]; then
       patch -F3 -p1 < ${../patches/jetbrains-remote-dev.patch}
+
+      patch -F3 -p1 < ${../patches/jetbrains-remote-vmopts.patch}
+      substituteInPlace plugins/remote-dev-server/bin/launcher.sh --replace 'HINAME' '${hiName}'
     fi
 
     vmopts_file=bin/linux/${vmoptsName}
diff --git a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-vmopts.patch b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-vmopts.patch
new file mode 100644
index 000000000000..59f795996c78
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-vmopts.patch
@@ -0,0 +1,22 @@
+--- a/plugins/remote-dev-server/bin/launcher.sh
++++ b/plugins/remote-dev-server/bin/launcher.sh
+@@ -468,12 +468,16 @@ printf '\nide.ui.font.force.use.inter.font=true' >> "$TEMP_REMOTE_DEV_PROPERTIES
+ # --------------------------------
+
+ TEMP_REMOTE_DEV_VM_OPTIONS="$TEMP_SYSTEM_LIKE_DIR/pid.$$.temp.vmoptions"
+-if [ $IS_DARWIN -eq 1 ]; then
+-  cp "$IDE_BIN_DIR/${IDE_PRODUCT_VM_OPTIONS}.vmoptions" "$TEMP_REMOTE_DEV_VM_OPTIONS"
++if [[ -n "${HINAME_VM_OPTIONS+1}" ]]; then
++  BASE_VM_OPTIONS="${HINAME_VM_OPTIONS}"
++elif [ $IS_DARWIN -eq 1 ]; then
++  BASE_VM_OPTIONS="$IDE_BIN_DIR/${IDE_PRODUCT_VM_OPTIONS}.vmoptions"
+ else
+-  cp "$IDE_BIN_DIR/${IDE_PRODUCT_VM_OPTIONS}64.vmoptions" "$TEMP_REMOTE_DEV_VM_OPTIONS"
++  BASE_VM_OPTIONS="$IDE_BIN_DIR/${IDE_PRODUCT_VM_OPTIONS}64.vmoptions"
+ fi
+
++cp "$BASE_VM_OPTIONS" "$TEMP_REMOTE_DEV_VM_OPTIONS"
++
+ # [+ <IDE_HOME>.vmoptions (Toolbox style)
+ if [ -r "${IDE_HOME}.vmoptions" ]; then
+   cat "${IDE_HOME}.vmoptions" >>"$TEMP_REMOTE_DEV_VM_OPTIONS"
