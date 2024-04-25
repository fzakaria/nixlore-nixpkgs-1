From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains: refer to $XDG_CONFIG_HOME
Date: Thu, 25 Apr 2024 05:46:05 +0000
Message-ID: <306712.patch.060b3193189b@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712/commits/060b3193189beae0d21d88dd7ffba8a599cf43c3
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/linux.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index de43a9bcab2c..8b5f15c8b8fe 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -102,14 +102,15 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
     jdk=${jdk.home}
     item=${desktopItem}
 
-    BOOT_JDK_BASE_NAME=$(grep '\.jdk' "$out/$pname/bin/${loName}.sh" \
+    BOOT_JDK_FULL_NAME=$(grep '\.jdk' "$out/$pname/bin/${loName}.sh" \
                          | grep '^if' \
                          | head -n 1 \
                          | sed -e 's|\(.*\)".*|\1|' \
                                -e 's|.*"||' \
                                -e 's|.*/\(.*/.*\)|\1|')
-    BOOT_JDK_NAME="\$HOME/.config/JetBrains/$BOOT_JDK_BASE_NAME"
-    wrapProgram  "$out/$pname/bin/${loName}.sh" \
+    BOOT_JDK_DIR_NAME=$(dirname $BOOT_JDK_FULL_NAME)
+    BOOT_JDK_BASE_NAME=$(basename $BOOT_JDK_FULL_NAME)
+    wrapProgram "$out/$pname/bin/${loName}.sh" \
       --prefix PATH : "${lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
       --suffix PATH : "${lib.makeBinPath [ python3 ]}" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdPath}" \
@@ -120,12 +121,15 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
       --set-default JETBRAINSCLIENT_JDK "$jdk" \
       --set-default ${hiName}_JDK "$jdk" \
       --set-default ${hiName}_VM_OPTIONS ${vmoptsFile}
+
     sed -i -e '/^export ${hiName}_JDK=/afi' \
-        -e "/^export ${hiName}_JDK=/iif [[ ! -s \"$BOOT_JDK_NAME\" ]]; then" \
+        -e "/^export ${hiName}_JDK=/iCONFIG_HOME=\"\''${XDG_CONFIG_HOME-\''${HOME}/.config}/JetBrains/$BOOT_JDK_DIR_NAME\"\\
+    if [[ ! -s \"\$CONFIG_HOME/$BOOT_JDK_BASE_NAME\" ]]; then" \
         -e 's|^export ${hiName}_JDK\(.*\)|    export ${hiName}_JDK\1|' \
         "$out/$pname/bin/${loName}.sh"
+
     sed -i -e '/^export ${hiName}_VM_OPTIONS=/afi' \
-        -e "/^export ${hiName}_VM_OPTIONS=/iVMOPTS_STR=\"\$(dirname $BOOT_JDK_NAME)/*.vmoptions\"\\
+        -e "/^export ${hiName}_VM_OPTIONS=/iVMOPTS_STR=\"\$CONFIG_HOME/*.vmoptions\"\\
     VMOPTS=\"\$(echo \$VMOPTS_STR)\"\\
     if [[ -s \"\$VMOPTS\" ]]; then\\
         export ${hiName}_VM_OPTIONS=\$(cat \"\$VMOPTS\")\\
