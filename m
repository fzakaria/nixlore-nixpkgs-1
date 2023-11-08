From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ant: build from source
Date: Wed, 08 Nov 2023 18:17:47 +0000
Message-ID: <266313.patch.c0815bf02ee4@nixpkgs.nixlore.dev>
In-Reply-To: <266313@nixpkgs.nixlore.dev>
References: <266313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266313/commits/c0815bf02ee463519df94a13bc0be389aefa8026
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ant: build from source
---
 .../build-managers/apache-ant/default.nix     | 254 +++++++++++-------
 pkgs/top-level/all-packages.nix               |   5 +-
 2 files changed, 155 insertions(+), 104 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-ant/default.nix b/pkgs/development/tools/build-managers/apache-ant/default.nix
index 3cf880499944..11b9f4afe4c0 100644
--- a/pkgs/development/tools/build-managers/apache-ant/default.nix
+++ b/pkgs/development/tools/build-managers/apache-ant/default.nix
@@ -1,111 +1,161 @@
-{ fetchurl, lib, stdenv, coreutils, makeWrapper }:
+{ fetchzip
+, lib
+, stdenv
+, coreutils
+, makeWrapper
+, jdk
+, symlinkJoin
+}:
+
+rec {
+  ant = stdenv.mkDerivation rec {
+    pname = "ant";
+    version = "1.10.14";
+
+    nativeBuildInputs = [ makeWrapper jdk ];
+
+    src = fetchzip {
+      url = "mirror://apache/ant/source/apache-ant-${version}-src.tar.xz";
+      hash = "sha256-U/tFnXzbkVqnkMYQp9Mv90wYW+I5GkeDhefN04LUAcE=";
+    };
+
+    buildPhase = ''
+      export SOURCE_DATE_EPOCH=0
+      ./build.sh
+    '';
 
-stdenv.mkDerivation rec {
-  pname = "ant";
-  version = "1.10.11";
+    installPhase =
+      ''
+        mkdir -p $out/bin $out/lib
+        mv dist $out/lib/ant
+
+        # Get rid of the manual (35 MiB).  Maybe we should put this in a
+        # separate output.  Keep the antRun script since it's vanilla sh
+        # and needed for the <exec/> task (but since we set ANT_HOME to
+        # a weird value, we have to move antRun to a weird location).
+        # Get rid of the other Ant scripts since we provide our own.
+        mv $out/lib/ant/bin/antRun $out/bin/
+        rm -rf $out/lib/ant/{manual,bin,WHATSNEW}
+        mkdir $out/lib/ant/bin
+        mv $out/bin/antRun $out/lib/ant/bin/
+
+        cat >> $out/bin/ant <<EOF
+        #! ${stdenv.shell} -e
+
+        ANT_HOME=$out/lib/ant
+
+        # Find the JDK by looking for javac.  As a fall-back, find the
+        # JRE by looking for java.  The latter allows just the JRE to be
+        # used with (say) ECJ as the compiler.  Finally, allow the GNU
+        # JVM.
+        if [ -z "\''${JAVA_HOME-}" ]; then
+            for i in javac java gij; do
+                if p="\$(type -p \$i)"; then
+                    export JAVA_HOME="\$(${coreutils}/bin/dirname \$(${coreutils}/bin/dirname \$(${coreutils}/bin/readlink -f \$p)))"
+                    break
+                fi
+            done
+            if [ -z "\''${JAVA_HOME-}" ]; then
+                echo "\$0: cannot find the JDK or JRE" >&2
+                exit 1
+            fi
+        fi
+
+        if [ -z \$NIX_JVM ]; then
+            if [ -e \$JAVA_HOME/bin/java ]; then
+                NIX_JVM=\$JAVA_HOME/bin/java
+            elif [ -e \$JAVA_HOME/bin/gij ]; then
+                NIX_JVM=\$JAVA_HOME/bin/gij
+            else
+                NIX_JVM=java
+            fi
+        fi
+
+        LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
+
+        exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \
+            -Dant.home=\$ANT_HOME -Dant.library.dir="\$ANT_LIB" \
+            org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \
+            -cp "\$CLASSPATH" "\$@"
+        EOF
+
+        chmod +x $out/bin/ant
+      '';
+
+    meta = {
+      homepage = "https://ant.apache.org/";
+      description = "A Java-based build tool";
+
+      longDescription = ''
+        Apache Ant is a Java-based build tool.  In theory, it is kind of like
+        Make, but without Make's wrinkles.
+
+        Why another build tool when there is already make, gnumake, nmake, jam,
+        and others? Because all those tools have limitations that Ant's
+        original author couldn't live with when developing software across
+        multiple platforms.  Make-like tools are inherently shell-based -- they
+        evaluate a set of dependencies, then execute commands not unlike what
+        you would issue in a shell.  This means that you can easily extend
+        these tools by using or writing any program for the OS that you are
+        working on.  However, this also means that you limit yourself to the
+        OS, or at least the OS type such as Unix, that you are working on.
+
+        Ant is different.  Instead of a model where it is extended with
+        shell-based commands, Ant is extended using Java classes.  Instead of
+        writing shell commands, the configuration files are XML-based, calling
+        out a target tree where various tasks get executed.  Each task is run
+        by an object that implements a particular Task interface.
+      '';
+
+      license = lib.licenses.asl20;
+      maintainers = [ lib.maintainers.eelco ];
+      platforms = lib.platforms.all;
+    };
+  };
 
-  nativeBuildInputs = [ makeWrapper ];
+  ant-contrib = stdenv.mkDerivation rec {
+    pname = "ant-contrib";
+    version = "1.0b3";
 
-  src = fetchurl {
-    url = "mirror://apache/ant/binaries/apache-ant-${version}-bin.tar.bz2";
-    sha256 = "19m8xb7h6xm4jykzb79kakbx1pa4awaglw6z31pbfg8m5pmwkipz";
-  };
+    nativeBuildInputs = [ makeWrapper jdk ant ];
 
-  contrib = fetchurl {
-    url = "mirror://sourceforge/ant-contrib/ant-contrib-1.0b3-bin.tar.bz2";
-    sha256 = "1l8say86bz9gxp4yy777z7nm4j6m905pg342li1aphc14p5grvwn";
-  };
+    src = fetchzip {
+      url = "mirror://sourceforge/ant-contrib/ant-contrib-${version}-src.tar.bz2";
+      hash = "sha256-WCHIFcrVvUpiizM+VhE1R6DDpB0VxmD/seLpgfSG9Kg=";
+    };
 
-  installPhase =
-    ''
-      mkdir -p $out/bin $out/lib/ant
-      mv * $out/lib/ant/
-
-      # Get rid of the manual (35 MiB).  Maybe we should put this in a
-      # separate output.  Keep the antRun script since it's vanilla sh
-      # and needed for the <exec/> task (but since we set ANT_HOME to
-      # a weird value, we have to move antRun to a weird location).
-      # Get rid of the other Ant scripts since we provide our own.
-      mv $out/lib/ant/bin/antRun $out/bin/
-      rm -rf $out/lib/ant/{manual,bin,WHATSNEW}
-      mkdir $out/lib/ant/bin
-      mv $out/bin/antRun $out/lib/ant/bin/
-
-      # Install ant-contrib.
-      unpackFile $contrib
-      cp -p ant-contrib/ant-contrib-*.jar $out/lib/ant/lib/
-
-      cat >> $out/bin/ant <<EOF
-      #! ${stdenv.shell} -e
-
-      ANT_HOME=$out/lib/ant
-
-      # Find the JDK by looking for javac.  As a fall-back, find the
-      # JRE by looking for java.  The latter allows just the JRE to be
-      # used with (say) ECJ as the compiler.  Finally, allow the GNU
-      # JVM.
-      if [ -z "\''${JAVA_HOME-}" ]; then
-          for i in javac java gij; do
-              if p="\$(type -p \$i)"; then
-                  export JAVA_HOME="\$(${coreutils}/bin/dirname \$(${coreutils}/bin/dirname \$(${coreutils}/bin/readlink -f \$p)))"
-                  break
-              fi
-          done
-          if [ -z "\''${JAVA_HOME-}" ]; then
-              echo "\$0: cannot find the JDK or JRE" >&2
-              exit 1
-          fi
-      fi
-
-      if [ -z \$NIX_JVM ]; then
-          if [ -e \$JAVA_HOME/bin/java ]; then
-              NIX_JVM=\$JAVA_HOME/bin/java
-          elif [ -e \$JAVA_HOME/bin/gij ]; then
-              NIX_JVM=\$JAVA_HOME/bin/gij
-          else
-              NIX_JVM=java
-          fi
-      fi
-
-      LOCALCLASSPATH="\$ANT_HOME/lib/ant-launcher.jar\''${LOCALCLASSPATH:+:}\$LOCALCLASSPATH"
-
-      exec \$NIX_JVM \$NIX_ANT_OPTS \$ANT_OPTS -classpath "\$LOCALCLASSPATH" \
-          -Dant.home=\$ANT_HOME -Dant.library.dir="\$ANT_LIB" \
-          org.apache.tools.ant.launch.Launcher \$NIX_ANT_ARGS \$ANT_ARGS \
-          -cp "\$CLASSPATH" "\$@"
-      EOF
-
-      chmod +x $out/bin/ant
-    ''; # */
-
-  meta = {
-    homepage = "https://ant.apache.org/";
-    description = "A Java-based build tool";
-
-    longDescription = ''
-      Apache Ant is a Java-based build tool.  In theory, it is kind of like
-      Make, but without Make's wrinkles.
-
-      Why another build tool when there is already make, gnumake, nmake, jam,
-      and others? Because all those tools have limitations that Ant's
-      original author couldn't live with when developing software across
-      multiple platforms.  Make-like tools are inherently shell-based -- they
-      evaluate a set of dependencies, then execute commands not unlike what
-      you would issue in a shell.  This means that you can easily extend
-      these tools by using or writing any program for the OS that you are
-      working on.  However, this also means that you limit yourself to the
-      OS, or at least the OS type such as Unix, that you are working on.
-
-      Ant is different.  Instead of a model where it is extended with
-      shell-based commands, Ant is extended using Java classes.  Instead of
-      writing shell commands, the configuration files are XML-based, calling
-      out a target tree where various tasks get executed.  Each task is run
-      by an object that implements a particular Task interface.
+    postPatch = ''
+      substituteInPlace build.properties --replace "1.4" "8"
     '';
 
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.eelco ];
-    platforms = lib.platforms.all;
+    buildPhase = ''
+      export SOURCE_DATE_EPOCH=0
+      ant -f build.xml jar
+    '';
+
+    checkPhase = ''
+      ant -f build.xml test
+    '';
+
+    installPhase = ''
+      mkdir -p $out/lib/ant/lib/
+      cp -p target/ant-contrib.jar $out/lib/ant/lib/
+    '';
+
+    meta = {
+      homepage = "https://ant-contrib.sourceforge.net/";
+      description = "A collection of tasks for Apache Ant";
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      maintainers = [ lib.maintainers.eelco ];
+      platforms = lib.platforms.all;
+    };
+  };
+
+  ant-with-contrib = symlinkJoin {
+    name = "ant-with-contrib";
+    paths = [ ant ant-contrib ];
+
+    inherit (ant) meta;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60b5802a02a5..dc697a844e1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18448,8 +18448,9 @@ with pkgs;
 
   antlr = antlr4;
 
-  apacheAnt = callPackage ../development/tools/build-managers/apache-ant { };
-  ant = apacheAnt;
+  inherit (callPackages ../development/tools/build-managers/apache-ant { })
+    ant ant-contrib ant-with-contrib;
+  apacheAnt = ant;
 
   apacheKafka = apacheKafka_3_5;
   apacheKafka_2_8 = callPackage ../servers/apache-kafka { majorVersion = "2.8"; };
