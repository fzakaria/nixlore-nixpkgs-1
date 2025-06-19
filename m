From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nexus3: init at 3.96.3-01
Date: Thu, 19 Jun 2025 19:55:03 +0000
Message-ID: <418246.patch.405ab9dd9f60@nixpkgs.nixlore.dev>
In-Reply-To: <418246@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246/commits/405ab9dd9f606407837b74c52c62b7886c0bd838
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://help.sonatype.com/en/sonatype-nexus-repository-3-96-0-release-notes.html
---
 pkgs/by-name/ne/nexus_3/nexus-bin.patch     | 27 ++++++++
 pkgs/by-name/ne/nexus_3/nexus-vm-opts.patch | 14 +++++
 pkgs/by-name/ne/nexus_3/package.nix         | 68 +++++++++++++++++++++
 3 files changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/ne/nexus_3/nexus-bin.patch
 create mode 100644 pkgs/by-name/ne/nexus_3/nexus-vm-opts.patch
 create mode 100644 pkgs/by-name/ne/nexus_3/package.nix

diff --git a/pkgs/by-name/ne/nexus_3/nexus-bin.patch b/pkgs/by-name/ne/nexus_3/nexus-bin.patch
new file mode 100644
index 000000000000..ae8fb3e8b5b7
--- /dev/null
+++ b/pkgs/by-name/ne/nexus_3/nexus-bin.patch
@@ -0,0 +1,27 @@
+diff --git a/bin/nexus b/bin/nexus
+index 1a128c50a366..e0d9c7678f08
+--- a/bin/nexus
++++ b/bin/nexus
+@@ -11,8 +11,12 @@
+ ### END INIT INFO
+ 
+ original_dir=`pwd`
++scriptname=$0
+ 
+-actualfile=$(realpath "$0")
++if [ -z "$ALTERNATIVE_NAME" ]; then
++  scriptname=`dirname $0`"/"$ALTERNATIVE_NAME
++fi
++actualfile=$(realpath "$scriptname")
+ progname=`basename "$actualfile"`
+ linkdir=`dirname "$actualfile"`
+ HOME="$linkdir"
+@@ -217,7 +221,7 @@ case "$1" in
+     cd "$original_dir" || exit 1
+   ;;
+   *)
+-    echo "Usage: $0 {start|stop|run|run-redirect|status|restart|force-reload}"
++    echo "Usage: $scriptname {start|stop|run|run-redirect|status|restart|force-reload}"
+     exit 1
+   ;;
+ esac
diff --git a/pkgs/by-name/ne/nexus_3/nexus-vm-opts.patch b/pkgs/by-name/ne/nexus_3/nexus-vm-opts.patch
new file mode 100644
index 000000000000..10bbb09e7ae2
--- /dev/null
+++ b/pkgs/by-name/ne/nexus_3/nexus-vm-opts.patch
@@ -0,0 +1,14 @@
+diff --git a/bin/nexus b/bin/nexus
+index 5bd5c88a8fec..bd8080821b5d
+--- a/bin/nexus
++++ b/bin/nexus
+@@ -139,7 +139,8 @@ read_vmoptions() {
+
+ cd "$HOME" || exit 1
+ vmoptions_val=""
+-read_vmoptions "nexus.vmoptions"
++VM_OPTS=${VM_OPTS_FILE:-"$linkdir/$ALTERNATIVE_NAME.vmoptions"}
++read_vmoptions "$VM_OPTS"
+ INSTALL4J_ADD_VM_PARAMS="$INSTALL4J_ADD_VM_PARAMS $vmoptions_val"
+
+ # deduce the chosen data directory and prepare log and tmp directories  
diff --git a/pkgs/by-name/ne/nexus_3/package.nix b/pkgs/by-name/ne/nexus_3/package.nix
new file mode 100644
index 000000000000..7820e4376ed1
--- /dev/null
+++ b/pkgs/by-name/ne/nexus_3/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jdk21_headless,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nexus";
+  version = "3.96.3-01";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://download.sonatype.com/nexus/3/nexus-${version}-linux-x86_64.tar.gz";
+    hash = "sha256-Yo1U0GoA0Lc68Dl3oIu8u1YZOxlbjVlO7P5MMSuI5vE=";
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
+      --replace-fail =. =$out
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -rfv * $out
+    # Remove bundled runtime
+    rm -fvr $out/jdk/
+    rm -fv $out/bin/nexus.bat
+
+    wrapProgram $out/bin/nexus \
+      --set-default APP_JAVA_HOME ${jdk21_headless} \
+      --set ALTERNATIVE_NAME "nexus"
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) nexus;
+  };
+
+  meta = {
+    description = "Repository manager for binary software components";
+    homepage = "https://www.sonatype.com/products/sonatype-nexus-oss";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.epl10;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      transcaffeine
+    ];
+  };
+}
