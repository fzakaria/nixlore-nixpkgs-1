From: "Raphael Das Gupta" <raphael.dasgupta@ost.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-hop: init at 2.17.0
Date: Fri, 11 Apr 2025 13:11:20 +0000
Message-ID: <397937.patch.23b60a6fdb2f@nixpkgs.nixlore.dev>
In-Reply-To: <397937@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937/commits/23b60a6fdb2ffe4eed7ebe767fc3d465c9a724ea
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes https://github.com/NixOS/nixpkgs/issues/390511
---
 .../disable-incompatible-tests.patch          |  96 ++++++++++++++
 pkgs/by-name/ap/apache-hop/package.nix        | 120 ++++++++++++++++++
 pkgs/by-name/ap/apache-hop/wrapper.sh         |  57 +++++++++
 3 files changed, 273 insertions(+)
 create mode 100644 pkgs/by-name/ap/apache-hop/disable-incompatible-tests.patch
 create mode 100644 pkgs/by-name/ap/apache-hop/package.nix
 create mode 100644 pkgs/by-name/ap/apache-hop/wrapper.sh

diff --git a/pkgs/by-name/ap/apache-hop/disable-incompatible-tests.patch b/pkgs/by-name/ap/apache-hop/disable-incompatible-tests.patch
new file mode 100644
index 000000000000..a29d05716064
--- /dev/null
+++ b/pkgs/by-name/ap/apache-hop/disable-incompatible-tests.patch
@@ -0,0 +1,96 @@
+diff --git a/core/src/test/java/org/apache/hop/core/ConstTest.java b/core/src/test/java/org/apache/hop/core/ConstTest.java
+index f582e71..daf52a6 100644
+--- a/core/src/test/java/org/apache/hop/core/ConstTest.java
++++ b/core/src/test/java/org/apache/hop/core/ConstTest.java
+@@ -36,6 +36,7 @@ import org.apache.hop.junit.rules.RestoreHopEnvironment;
+ import org.junit.Assert;
+ import org.junit.ClassRule;
+ import org.junit.Test;
++import org.junit.jupiter.api.Disabled;
+ 
+ /** Test class for the basic functionality of Const. */
+ public class ConstTest {
+@@ -4033,6 +4034,7 @@ public class ConstTest {
+     assertEquals(2, Const.getOccurenceString("foo bar bazfoo", "foo"));
+   }
+ 
++  @Disabled("Can't connect to X11 window server from within sandbox")
+   @Test
+   public void testGetAvailableFontNames() {
+     assertTrue(Const.getAvailableFontNames().length > 0);
+diff --git a/core/src/test/java/org/apache/hop/core/svg/HopSvgGraphics2DTest.java b/core/src/test/java/org/apache/hop/core/svg/HopSvgGraphics2DTest.java
+index 8ef2b90..c5bb21a 100644
+--- a/core/src/test/java/org/apache/hop/core/svg/HopSvgGraphics2DTest.java
++++ b/core/src/test/java/org/apache/hop/core/svg/HopSvgGraphics2DTest.java
+@@ -24,6 +24,7 @@ import com.fasterxml.jackson.dataformat.xml.XmlMapper;
+ import org.apache.commons.lang.SystemUtils;
+ import org.junit.Before;
+ import org.junit.Test;
++import org.junit.jupiter.api.Disabled;
+ 
+ public class HopSvgGraphics2DTest {
+ 
+@@ -56,6 +57,7 @@ public class HopSvgGraphics2DTest {
+           + "  </g>\n"
+           + "</svg>\n";
+ 
++  @Disabled("No GraphicsEnvironment in sandbox")
+   @Test
+   public void testNewDocumentXml() throws Exception {
+     HopSvgGraphics2D graphics2D = HopSvgGraphics2D.newDocument();
+@@ -65,6 +67,7 @@ public class HopSvgGraphics2DTest {
+     assertEquals(basicSVGNode, graphic2DNode);
+   }
+ 
++  @Disabled("No GraphicsEnvironment in sandbox")
+   @Test
+   public void testNewDocumentSimpleXml() throws Exception {
+     HopSvgGraphics2D graphics2D = HopSvgGraphics2D.newDocument();
+diff --git a/plugins/tech/cassandra/src/test/java/org/apache/hop/pipeline/transforms/cassandrasstableoutput/SSTableOutputTest.java b/plugins/tech/cassandra/src/test/java/org/apache/hop/pipeline/transforms/cassandrasstableoutput/SSTableOutputTest.java
+index 81df361..6713ca9 100644
+--- a/plugins/tech/cassandra/src/test/java/org/apache/hop/pipeline/transforms/cassandrasstableoutput/SSTableOutputTest.java
++++ b/plugins/tech/cassandra/src/test/java/org/apache/hop/pipeline/transforms/cassandrasstableoutput/SSTableOutputTest.java
+@@ -28,6 +28,7 @@ import org.apache.hop.pipeline.transforms.mock.TransformMockHelper;
+ import org.junit.jupiter.api.AfterAll;
+ import org.junit.jupiter.api.AfterEach;
+ import org.junit.jupiter.api.BeforeAll;
++import org.junit.jupiter.api.Disabled;
+ import org.junit.jupiter.api.Test;
+ 
+ class SSTableOutputTest {
+@@ -60,6 +61,7 @@ class SSTableOutputTest {
+     }
+   }
+ 
++  @Disabled("SecurityManager is no longer supported in modern JDKs. See JEP 411 https://openjdk.org/jeps/411")
+   @Test
+   void testDisableSystemExit() throws Exception {
+     assertThrows(
+diff --git a/plugins/tech/minio/src/test/java/org/apache/hop/vfs/minio/MinioFileSystemTest.java b/plugins/tech/minio/src/test/java/org/apache/hop/vfs/minio/MinioFileSystemTest.java
+index 9d8fab1..a6a4de6 100644
+--- a/plugins/tech/minio/src/test/java/org/apache/hop/vfs/minio/MinioFileSystemTest.java
++++ b/plugins/tech/minio/src/test/java/org/apache/hop/vfs/minio/MinioFileSystemTest.java
+@@ -28,6 +28,7 @@ import org.apache.commons.vfs2.FileType;
+ import org.apache.hop.core.util.StorageUnitConverter;
+ import org.apache.hop.junit.rules.RestoreHopEnvironmentExtension;
+ import org.junit.jupiter.api.BeforeEach;
++import org.junit.jupiter.api.Disabled;
+ import org.junit.jupiter.api.Test;
+ import org.junit.jupiter.api.extension.ExtendWith;
+ 
+@@ -190,6 +191,7 @@ class MinioFileSystemTest {
+     assertEquals(1073741824L, fileSystem.convertToLong("1GB"), "1GB should be 1073741824 bytes");
+   }
+ 
++  @Disabled("Requires external certificate file not available in sandboxed builds")
+   @Test
+   void testGetClient() {
+     fileSystem.setEndPointHostname("localhost");
+@@ -219,6 +221,7 @@ class MinioFileSystemTest {
+     assertNotNull(fs, "FileSystem should be created with null options");
+   }
+ 
++  @Disabled("Requires external certificate file not available in sandboxed builds")
+   @Test
+   void testSetClient() {
+     fileSystem.setEndPointHostname("localhost");
diff --git a/pkgs/by-name/ap/apache-hop/package.nix b/pkgs/by-name/ap/apache-hop/package.nix
new file mode 100644
index 000000000000..4b0ccc43417f
--- /dev/null
+++ b/pkgs/by-name/ap/apache-hop/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  apache-hop,
+  fetchzip,
+  bash,
+  jre,
+  maven,
+  openjdk17,
+  jdk ? openjdk17,
+  unzip,
+  swt,
+  glib,
+  testers,
+  writeShellScript,
+}:
+
+let
+  version = "2.17.0";
+  swtPkg = swt.override { jdk = jdk; };
+  hopDir = "$out/share/apache-hop";
+  wrapHopTool = toolName: ''
+    substitute "${wrapperTemplatePath}" "$out/bin/${toolName}" \
+      --subst-var-by bash "${bash}/bin/bash" \
+      --subst-var-by swtLibDir "${lib.getLib swtPkg}/lib" \
+      --subst-var-by glibLibDir "${lib.getLib glib}/lib" \
+      --subst-var-by version  "${version}" \
+      --subst-var-by hopDir "${hopDir}" \
+      --subst-var-by jre "${jre}" \
+      --subst-var-by toolName "${toolName}" \
+      --subst-var out
+    chmod +x "$out/bin/${toolName}"
+  '';
+  wrapperTemplatePath = builtins.path {
+    path = ./wrapper.sh;
+    recursive = false;
+  };
+  hopTools = [
+    "hop-conf"
+    "hop-encrypt"
+    "hop-gui"
+    "hop-import"
+    "hop-run"
+    "hop-search"
+    "hop-server"
+  ];
+in
+maven.buildMavenPackage rec {
+  pname = "apache-hop";
+  inherit version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://www.apache.org/dyn/closer.cgi?filename=hop/${version}/apache-hop-${version}-src.tar.gz&action=download";
+    hash = "sha256-WfXC71IQoGpszVn0mcP50dNbEWbAsPuzt9m170p0pjY=";
+  };
+
+  patches = [
+    ./disable-incompatible-tests.patch
+  ];
+
+  mvnHash = "sha256-8k6I6faAVdzvXOxvz3GMbsraZEc2h1OmBwCZsmSsjX0=";
+  mvnJdk = jdk;
+
+  nativeBuildInputs = [
+    unzip
+  ];
+  buildInputs = [
+    swtPkg
+    glib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin ${hopDir}
+    unzip assemblies/client/target/hop-client-${version}.zip -d ${hopDir}
+
+    ${lib.concatMapStringsSep "\n" wrapHopTool hopTools}
+
+    runHook postInstall
+  '';
+
+  passthru.tests =
+    let
+      with-home = writeShellScript "with-home" ''
+        export HOME=$(mktemp -d)
+        ${apache-hop}/bin/"$@" | grep -xv "The standard projects folder to browse to in the GUI is set to '$(HOME)/.config/apache-hop/config/projects'"
+        # Exit code of «${apache-hop}/bin/"$@"» consciously ignored here,
+        # because for some reason, it's 1 for the hop tools that support --version
+        # when invoked with that option (or with its short form, -v)
+      '';
+    in
+    {
+      versionHopConf = testers.testVersion {
+        package = apache-hop;
+        command = "${with-home} hop-conf --version";
+      };
+      versionHopRun = testers.testVersion {
+        package = apache-hop;
+        command = "${with-home} hop-run --version";
+      };
+      versionHopImport = testers.testVersion {
+        package = apache-hop;
+        command = "${with-home} hop-import --version";
+      };
+      versionHopSearch = testers.testVersion {
+        package = apache-hop;
+        command = "${with-home} hop-search --version";
+      };
+    };
+
+  meta = {
+    description = "Data integration platform";
+    homepage = "https://hop.apache.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ das-g ];
+  };
+}
diff --git a/pkgs/by-name/ap/apache-hop/wrapper.sh b/pkgs/by-name/ap/apache-hop/wrapper.sh
new file mode 100644
index 000000000000..37edb8197a0f
--- /dev/null
+++ b/pkgs/by-name/ap/apache-hop/wrapper.sh
@@ -0,0 +1,57 @@
+#! @bash@ -e
+
+# Set script to abort when any variable is used without fallback without being set:
+set -u
+
+# Set the library search path, so that SWT and GLib will be found:
+export LD_LIBRARY_PATH="${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}@swtLibDir@:@glibLibDir@"
+
+# Set up the below directory paths relative to $XDG_CONFIG_HOME
+# but fall back to ~/.config if the former is not set:
+XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
+
+# At runtime, Apache Hop stores some data.
+# By default, it would do so at at subdirs of where the contents
+# of hop-client-@version@.zip were unpacked,
+# thus in our case at "@hopDir@/hop/…", which is not user-writable.
+# We override this behavior by setting environment variables
+# (see <https://hop.apache.org/manual/@version@/variables.html#_environment_variables_2>)
+# and by running hop-conf
+# (see <https://hop.apache.org/manual/@version@/hop-tools/hop-conf/hop-conf.html>).
+
+# If not set …
+if [[ ! -v HOP_AUDIT_FOLDER ]]; then
+  # Set where Hop stores "audit information"
+  # (includes last opened files per project, zoom size):
+  export HOP_AUDIT_FOLDER="$XDG_CONFIG_HOME/apache-hop/audit"
+  # Create that directory, if it does not exist yet:
+  mkdir -p "$HOP_AUDIT_FOLDER"
+fi
+
+# If not set …
+if [[ ! -v HOP_CONFIG_FOLDER ]]; then
+  # Set where Hop stores configuration:
+  export HOP_CONFIG_FOLDER="$XDG_CONFIG_HOME/apache-hop/config"
+  # Create the parent of that dir, if it does not exist yet:
+  mkdir -p "$(dirname "$HOP_CONFIG_FOLDER")"
+
+  # If the config dir itself does not exist yet, …
+  if [ ! -d "$HOP_CONFIG_FOLDER" ]; then
+    # … create and populate it by copying the default initial contents:
+    cp -na --no-preserve=ownership "@hopDir@/hop/config/" "$HOP_CONFIG_FOLDER"
+
+    # … and make them user-writable:
+    chmod u+w "$HOP_CONFIG_FOLDER" -R
+
+    # … and then run hop-conf to set the standard projects directory
+    # (used e.g. as initial position of the directory chooser dialog
+    # when creating a project),
+    # to be subdir projects/ of the config directory
+    # as the former would otherwise still default to
+    # "@hopDir@/hop/config/projects/",
+    # which is of course also not user-writable:
+    "@out@/bin/hop-conf" --standard-projects-folder "$HOP_CONFIG_FOLDER/projects"
+  fi
+fi
+export HOP_JAVA_HOME="@jre@"
+exec @hopDir@/hop/@toolName@.sh "$@"
