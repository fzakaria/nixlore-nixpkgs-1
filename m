From: "hitsmaxft" <mfthits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add arthas
Date: Sun, 31 Dec 2023 12:30:24 +0000
Message-ID: <277907.patch.5fb4229d9771@nixpkgs.nixlore.dev>
In-Reply-To: <277907@nixpkgs.nixlore.dev>
References: <277907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277907/commits/5fb4229d97718d077e5065f88dc8d25d439e43b4
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/java/arthas/builder.sh | 34 +++++++++++
 .../development/tools/java/arthas/default.nix | 57 +++++++++++++++++++
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/tools/java/arthas/builder.sh
 create mode 100644 pkgs/development/tools/java/arthas/default.nix

diff --git a/pkgs/development/tools/java/arthas/builder.sh b/pkgs/development/tools/java/arthas/builder.sh
new file mode 100644
index 000000000000..a160d9aaf43e
--- /dev/null
+++ b/pkgs/development/tools/java/arthas/builder.sh
@@ -0,0 +1,34 @@
+
+unset PATH
+
+for p in $baseInputs $buildInputs; do
+  if [ -d $p/bin ]; then
+    export PATH="$p/bin${PATH:+:}$PATH"
+  fi
+  if [ -d $p/lib/pkgconfig ]; then
+    export PKG_CONFIG_PATH="$p/lib/pkgconfig${PKG_CONFIG_PATH:+:}$PKG_CONFIG_PATH"
+  fi
+done
+
+if [ -e .attrs.sh ]; then source .attrs.sh; fi
+source $stdenv/setup
+
+unpackPhase
+
+mkdir -p $out/arthas
+
+
+echo "binPath: ${binPATH}"
+
+echo $src
+ls -alh $src
+
+cp -r $src/* $out/arthas
+
+export baseDir="$out/arthas"
+
+makeWrapper $baseDir/as.sh $out/bin/as --set-default JAVA_HOME "$jdk" 
+
+makeWrapper $baseDir/as.sh $out/bin/arthas --set-default JAVA_HOME "$jdk"
+
+runHook postInstall
diff --git a/pkgs/development/tools/java/arthas/default.nix b/pkgs/development/tools/java/arthas/default.nix
new file mode 100644
index 000000000000..fba2b22030b1
--- /dev/null
+++ b/pkgs/development/tools/java/arthas/default.nix
@@ -0,0 +1,57 @@
+
+{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
+, lib ? pkgs.lib
+, stdenv ? pkgs.stdenv
+, fetchurl? pkgs.fetchurl
+, fetchzip? pkgs.fetchzip
+, jdk? pkgs.jdk
+, makeWrapper ? pkgs.makeWrapper
+}:
+stdenv.mkDerivation rec {
+  pname = "arthas";
+  version = "3.7.1";
+
+  inherit jdk;
+
+  inherit (pkgs)  gawk gnused gnugrep inetutils curl;
+
+  baseInputs = with pkgs; [gawk  inetutils curl];
+
+  src = fetchzip {
+      url = "https://github.com/alibaba/arthas/releases/download/arthas-all-${version}/arthas-bin.zip";
+      hash = "sha256-dN50xjQqfo17QwaQSSPcaHo3p6AfsGRQjRJ3MSwAbLg=";
+      # curlOptsList = ["-x" "http://127.0.0.1:7890"];
+      stripRoot=false;
+  };
+
+  builder = "${pkgs.bash}/bin/bash";
+  args = [./builder.sh ];
+
+
+  postInstall = ''
+        wrapProgram $out/arthas/as.sh \
+    --set PATH ${lib.makeBinPath [
+      pkgs.bash
+      pkgs.gawk
+      pkgs.gnugrep
+      pkgs.curl
+      pkgs.unzip
+      pkgs.inetutils
+      jdk
+      pkgs.coreutils
+    ]}
+'';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+
+  system = builtins.currentSystem;
+
+  meta = with lib; {
+      description = "Java Diagnostic Tool,Arthas allows developers to troubleshoot production issues for Java applications without modifying code or restarting servers.";
+      homepage = "https://arthas.aliyun.com/";
+      license = licenses.apache;
+      platforms = platforms.mesaPlatforms;
+      maintainers = with maintainers; [ hitsmaxft ];
+  };
+  }
