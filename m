From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nexus: move to pkgs/by-name
Date: Tue, 02 Jul 2024 16:06:28 +0000
Message-ID: <324085.patch.ffc8d31212d6@nixpkgs.nixlore.dev>
In-Reply-To: <324085@nixpkgs.nixlore.dev>
References: <324085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324085/commits/ffc8d31212d6a93d09df668fe46b8286aaa20835
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexus/nexus-bin.patch         | 48 ++++++++++++++
 pkgs/by-name/ne/nexus/nexus-vm-opts.patch     | 14 ++++
 pkgs/by-name/ne/nexus/package.nix             | 65 +++++++++++++++++++
 .../repository-managers/nexus/default.nix     | 65 -------------------
 .../repository-managers/nexus/nexus-bin.patch | 48 --------------
 .../nexus/nexus-vm-opts.patch                 | 14 ----
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 127 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/by-name/ne/nexus/nexus-bin.patch
 create mode 100644 pkgs/by-name/ne/nexus/nexus-vm-opts.patch
 create mode 100644 pkgs/by-name/ne/nexus/package.nix
 delete mode 100644 pkgs/development/tools/repository-managers/nexus/default.nix
 delete mode 100644 pkgs/development/tools/repository-managers/nexus/nexus-bin.patch
 delete mode 100644 pkgs/development/tools/repository-managers/nexus/nexus-vm-opts.patch

diff --git a/pkgs/by-name/ne/nexus/nexus-bin.patch b/pkgs/by-name/ne/nexus/nexus-bin.patch
new file mode 100644
index 000000000000..14bcc973aae7
--- /dev/null
+++ b/pkgs/by-name/ne/nexus/nexus-bin.patch
@@ -0,0 +1,48 @@
+diff --git a/bin/nexus b/bin/nexus
+index d06cb44..37c606e 100755
+--- a/bin/nexus
++++ b/bin/nexus
+@@ -88,7 +88,7 @@ create_db_entry() {
+   fi
+   db_new_file=${db_file}_new
+   if [ -f "$db_file" ]; then
+-    awk '$2 != "'"$test_dir"'" {print $0}' $db_file > $db_new_file
++    awk '$2 != "'"$test_dir"'" {print $scriptname}' $db_file > $db_new_file
+     rm "$db_file"
+     mv "$db_new_file" "$db_file"
+   fi
+@@ -246,7 +246,7 @@ read_vmoptions() {
+ 
+ unpack_file() {
+   if [ -f "$1" ]; then
+-    jar_file=`echo "$1" | awk '{ print substr($0,1,length-5) }'`
++    jar_file=`echo "$1" | awk '{ print substr($scriptname,1,length-5) }'`
+     bin/unpack200 -r "$1" "$jar_file"
+ 
+     if [ $? -ne 0 ]; then
+@@ -377,9 +377,14 @@ fi
+ 
+ old_pwd=`pwd`
+ 
+-progname=`basename "$0"`
+-linkdir=`dirname "$0"`
++scriptname=$0
+ 
++if [ ! -z "$ALTERNATIVE_NAME" ]; then
++  scriptname=`dirname "$0"`"/"$ALTERNATIVE_NAME
++fi
++
++progname=`basename "$scriptname"`
++linkdir=`dirname "$scriptname"`
+ cd "$linkdir"
+ prg="$progname"
+ 
+@@ -590,7 +595,7 @@ return_code=$?
+ 
+     ;;
+     *)
+-        echo "Usage: $0 {start|stop|run|run-redirect|status|restart|force-reload}"
++        echo "Usage: $scriptname {start|stop|run|run-redirect|status|restart|force-reload}"
+         exit 1
+     ;;
+ esac
diff --git a/pkgs/by-name/ne/nexus/nexus-vm-opts.patch b/pkgs/by-name/ne/nexus/nexus-vm-opts.patch
new file mode 100644
index 000000000000..744b4b96a56b
--- /dev/null
+++ b/pkgs/by-name/ne/nexus/nexus-vm-opts.patch
@@ -0,0 +1,14 @@
+diff --git a/bin/nexus b/bin/nexus
+index e7ed3fb..8db766b 100755
+--- a/bin/nexus
++++ b/bin/nexus
+@@ -440,7 +440,8 @@ add_class_path "$app_home/lib/boot/org.apache.karaf.diagnostic.boot-4.0.9.jar"
+ add_class_path "$app_home/lib/boot/org.apache.karaf.jaas.boot-4.0.9.jar"
+ 
+ vmoptions_val=""
+-read_vmoptions "$prg_dir/$progname.vmoptions"
++VM_OPTS=${VM_OPTS_FILE:-"$prg_dir/$progname.vmoptions"}
++read_vmoptions "$VM_OPTS"
+ INSTALL4J_ADD_VM_PARAMS="$INSTALL4J_ADD_VM_PARAMS $vmoptions_val"
+ 
+ 
diff --git a/pkgs/by-name/ne/nexus/package.nix b/pkgs/by-name/ne/nexus/package.nix
new file mode 100644
index 000000000000..00e4e7325e04
--- /dev/null
+++ b/pkgs/by-name/ne/nexus/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jre_headless,
+  gawk,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nexus";
+  version = "3.69.0-02";
+
+  src = fetchurl {
+    url = "https://download.sonatype.com/nexus/3/nexus-${version}-unix.tar.gz";
+    hash = "sha256-7sgLPuM93mFEPlTd3qJY+FGVHErvgcTGJWwSBcqBgWI=";
+  };
+
+  preferLocalBuild = true;
+
+  sourceRoot = "${pname}-${version}";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  patches = [
+    ./nexus-bin.patch
+    ./nexus-vm-opts.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace bin/nexus.vmoptions \
+      --replace-fail ../sonatype-work /var/lib/sonatype-work \
+      --replace-fail etc/karaf $out/etc/karaf \
+      --replace-fail =. =$out
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -rfv * .install4j $out
+    rm -fv $out/bin/nexus.bat
+
+    wrapProgram $out/bin/nexus \
+      --set JAVA_HOME ${jre_headless} \
+      --set ALTERNATIVE_NAME "nexus" \
+      --prefix PATH "${lib.makeBinPath [ gawk ]}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Repository manager for binary software components";
+    homepage = "https://www.sonatype.com/products/sonatype-nexus-oss";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.epl10;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      aespinosa
+      ironpinguin
+      luftmensch-luftmensch
+      zaninime
+    ];
+  };
+}
diff --git a/pkgs/development/tools/repository-managers/nexus/default.nix b/pkgs/development/tools/repository-managers/nexus/default.nix
deleted file mode 100644
index 00e4e7325e04..000000000000
--- a/pkgs/development/tools/repository-managers/nexus/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  jre_headless,
-  gawk,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nexus";
-  version = "3.69.0-02";
-
-  src = fetchurl {
-    url = "https://download.sonatype.com/nexus/3/nexus-${version}-unix.tar.gz";
-    hash = "sha256-7sgLPuM93mFEPlTd3qJY+FGVHErvgcTGJWwSBcqBgWI=";
-  };
-
-  preferLocalBuild = true;
-
-  sourceRoot = "${pname}-${version}";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  patches = [
-    ./nexus-bin.patch
-    ./nexus-vm-opts.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace bin/nexus.vmoptions \
-      --replace-fail ../sonatype-work /var/lib/sonatype-work \
-      --replace-fail etc/karaf $out/etc/karaf \
-      --replace-fail =. =$out
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -rfv * .install4j $out
-    rm -fv $out/bin/nexus.bat
-
-    wrapProgram $out/bin/nexus \
-      --set JAVA_HOME ${jre_headless} \
-      --set ALTERNATIVE_NAME "nexus" \
-      --prefix PATH "${lib.makeBinPath [ gawk ]}"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Repository manager for binary software components";
-    homepage = "https://www.sonatype.com/products/sonatype-nexus-oss";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.epl10;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      aespinosa
-      ironpinguin
-      luftmensch-luftmensch
-      zaninime
-    ];
-  };
-}
diff --git a/pkgs/development/tools/repository-managers/nexus/nexus-bin.patch b/pkgs/development/tools/repository-managers/nexus/nexus-bin.patch
deleted file mode 100644
index 14bcc973aae7..000000000000
--- a/pkgs/development/tools/repository-managers/nexus/nexus-bin.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/bin/nexus b/bin/nexus
-index d06cb44..37c606e 100755
---- a/bin/nexus
-+++ b/bin/nexus
-@@ -88,7 +88,7 @@ create_db_entry() {
-   fi
-   db_new_file=${db_file}_new
-   if [ -f "$db_file" ]; then
--    awk '$2 != "'"$test_dir"'" {print $0}' $db_file > $db_new_file
-+    awk '$2 != "'"$test_dir"'" {print $scriptname}' $db_file > $db_new_file
-     rm "$db_file"
-     mv "$db_new_file" "$db_file"
-   fi
-@@ -246,7 +246,7 @@ read_vmoptions() {
- 
- unpack_file() {
-   if [ -f "$1" ]; then
--    jar_file=`echo "$1" | awk '{ print substr($0,1,length-5) }'`
-+    jar_file=`echo "$1" | awk '{ print substr($scriptname,1,length-5) }'`
-     bin/unpack200 -r "$1" "$jar_file"
- 
-     if [ $? -ne 0 ]; then
-@@ -377,9 +377,14 @@ fi
- 
- old_pwd=`pwd`
- 
--progname=`basename "$0"`
--linkdir=`dirname "$0"`
-+scriptname=$0
- 
-+if [ ! -z "$ALTERNATIVE_NAME" ]; then
-+  scriptname=`dirname "$0"`"/"$ALTERNATIVE_NAME
-+fi
-+
-+progname=`basename "$scriptname"`
-+linkdir=`dirname "$scriptname"`
- cd "$linkdir"
- prg="$progname"
- 
-@@ -590,7 +595,7 @@ return_code=$?
- 
-     ;;
-     *)
--        echo "Usage: $0 {start|stop|run|run-redirect|status|restart|force-reload}"
-+        echo "Usage: $scriptname {start|stop|run|run-redirect|status|restart|force-reload}"
-         exit 1
-     ;;
- esac
diff --git a/pkgs/development/tools/repository-managers/nexus/nexus-vm-opts.patch b/pkgs/development/tools/repository-managers/nexus/nexus-vm-opts.patch
deleted file mode 100644
index 744b4b96a56b..000000000000
--- a/pkgs/development/tools/repository-managers/nexus/nexus-vm-opts.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/bin/nexus b/bin/nexus
-index e7ed3fb..8db766b 100755
---- a/bin/nexus
-+++ b/bin/nexus
-@@ -440,7 +440,8 @@ add_class_path "$app_home/lib/boot/org.apache.karaf.diagnostic.boot-4.0.9.jar"
- add_class_path "$app_home/lib/boot/org.apache.karaf.jaas.boot-4.0.9.jar"
- 
- vmoptions_val=""
--read_vmoptions "$prg_dir/$progname.vmoptions"
-+VM_OPTS=${VM_OPTS_FILE:-"$prg_dir/$progname.vmoptions"}
-+read_vmoptions "$VM_OPTS"
- INSTALL4J_ADD_VM_PARAMS="$INSTALL4J_ADD_VM_PARAMS $vmoptions_val"
- 
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bd9658c7540..771b65633732 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19016,10 +19016,6 @@ with pkgs;
 
   nix-build-uncached = callPackage ../development/tools/misc/nix-build-uncached { };
 
-  nexus = callPackage ../development/tools/repository-managers/nexus {
-    jre_headless = jre8_headless;
-  };
-
   nexusmods-app-unfree = callPackage ../by-name/ne/nexusmods-app/package.nix {
     enableUnfree = true;
   };
