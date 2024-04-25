From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains: respect boot java runtime settings
Date: Thu, 25 Apr 2024 05:46:04 +0000
Message-ID: <306712.patch.d5f0a46b0c8b@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712/commits/d5f0a46b0c8b85ae1e28088e9e885aac1f33ff41
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/bin/linux.nix           | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index ca70c4e4cec5..de43a9bcab2c 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -102,6 +102,13 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
     jdk=${jdk.home}
     item=${desktopItem}
 
+    BOOT_JDK_BASE_NAME=$(grep '\.jdk' "$out/$pname/bin/${loName}.sh" \
+                         | grep '^if' \
+                         | head -n 1 \
+                         | sed -e 's|\(.*\)".*|\1|' \
+                               -e 's|.*"||' \
+                               -e 's|.*/\(.*/.*\)|\1|')
+    BOOT_JDK_NAME="\$HOME/.config/JetBrains/$BOOT_JDK_BASE_NAME"
     wrapProgram  "$out/$pname/bin/${loName}.sh" \
       --prefix PATH : "${lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
       --suffix PATH : "${lib.makeBinPath [ python3 ]}" \
@@ -113,6 +120,18 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
       --set-default JETBRAINSCLIENT_JDK "$jdk" \
       --set-default ${hiName}_JDK "$jdk" \
       --set-default ${hiName}_VM_OPTIONS ${vmoptsFile}
+    sed -i -e '/^export ${hiName}_JDK=/afi' \
+        -e "/^export ${hiName}_JDK=/iif [[ ! -s \"$BOOT_JDK_NAME\" ]]; then" \
+        -e 's|^export ${hiName}_JDK\(.*\)|    export ${hiName}_JDK\1|' \
+        "$out/$pname/bin/${loName}.sh"
+    sed -i -e '/^export ${hiName}_VM_OPTIONS=/afi' \
+        -e "/^export ${hiName}_VM_OPTIONS=/iVMOPTS_STR=\"\$(dirname $BOOT_JDK_NAME)/*.vmoptions\"\\
+    VMOPTS=\"\$(echo \$VMOPTS_STR)\"\\
+    if [[ -s \"\$VMOPTS\" ]]; then\\
+        export ${hiName}_VM_OPTIONS=\$(cat \"\$VMOPTS\")\\
+    else" \
+        -e 's|^export ${hiName}_VM_OPTIONS\(.*\)|    export ${hiName}_VM_OPTIONS\1|' \
+        "$out/$pname/bin/${loName}.sh"
 
     ln -s "$out/$pname/bin/${loName}.sh" $out/bin/$pname
     rm -rf $out/$pname/plugins/remote-dev-server/selfcontained/
