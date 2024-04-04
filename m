From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains.jdk: add a NixOS test
Date: Thu, 04 Apr 2024 21:12:39 +0000
Message-ID: <301653.patch.fd31c05543de@nixpkgs.nixlore.dev>
In-Reply-To: <301653@nixpkgs.nixlore.dev>
References: <301653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301653/commits/fd31c05543deb49e8e8f6fa7b91246e0650363fa
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test attempts to verify that JCEF works by building a simple browser
application and checking that it can display the `chrome://system` page.
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/jetbrains-jdk/BrowserTest.java    | 34 +++++++++++++++++++
 nixos/tests/jetbrains-jdk/default.nix         | 25 ++++++++++++++
 .../tests/jetbrains-jdk/jbr-browser-test.nix  | 30 ++++++++++++++++
 .../compilers/jetbrains-jdk/default.nix       | 10 ++++++
 5 files changed, 100 insertions(+)
 create mode 100644 nixos/tests/jetbrains-jdk/BrowserTest.java
 create mode 100644 nixos/tests/jetbrains-jdk/default.nix
 create mode 100644 nixos/tests/jetbrains-jdk/jbr-browser-test.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a625cd92e236..6ad60bee15fc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -481,6 +481,7 @@ in {
   jellyfin = handleTest ./jellyfin.nix {};
   jenkins = handleTest ./jenkins.nix {};
   jenkins-cli = handleTest ./jenkins-cli.nix {};
+  jetbrains-jdk = runTest ./jetbrains-jdk;
   jibri = handleTest ./jibri.nix {};
   jirafeau = handleTest ./jirafeau.nix {};
   jitsi-meet = handleTest ./jitsi-meet.nix {};
diff --git a/nixos/tests/jetbrains-jdk/BrowserTest.java b/nixos/tests/jetbrains-jdk/BrowserTest.java
new file mode 100644
index 000000000000..6d7021af9c3d
--- /dev/null
+++ b/nixos/tests/jetbrains-jdk/BrowserTest.java
@@ -0,0 +1,34 @@
+import com.jetbrains.cef.JCefAppConfig;
+import java.util.concurrent.CountDownLatch;
+import java.util.concurrent.TimeUnit;
+import javax.swing.JFrame;
+import org.cef.CefApp;
+import org.cef.CefSettings;
+import org.cef.browser.CefRendering;
+
+public class BrowserTest {
+    private static void fail(String message) {
+        throw new RuntimeException(message);
+    }
+
+    public static void main(String[] args) throws InterruptedException {
+        var started = CefApp.startup(args);
+        var config = JCefAppConfig.getInstance();
+
+	var settings = config.getCefSettings();
+	var app = CefApp.getInstance(settings);
+        var latch = new CountDownLatch(1);
+        app.onInitialization(s -> latch.countDown());
+        latch.await(30, TimeUnit.SECONDS);
+        if (latch.getCount() > 0) {
+            fail("CEF initialization timed out");
+        }
+
+        var client = app.createClient();
+        var browser = client.createBrowser("chrome://system", CefRendering.DEFAULT, false);
+        var frame = new JFrame("browser test");
+        frame.add(browser.getUIComponent());
+        frame.setSize(640, 480);
+        frame.setVisible(true);
+    }
+}
diff --git a/nixos/tests/jetbrains-jdk/default.nix b/nixos/tests/jetbrains-jdk/default.nix
new file mode 100644
index 000000000000..ff470537da82
--- /dev/null
+++ b/nixos/tests/jetbrains-jdk/default.nix
@@ -0,0 +1,25 @@
+# Tests if opening a JCEF window with chrome://about by building
+# and running a simple Java application using JBR.
+{ lib, ... }:
+{
+  name = "jetbrains-jdk-jcef";
+
+  meta.maintainers = with lib.maintainers; [ liff ];
+
+  enableOCR = true;
+
+  nodes.machine =
+    { lib, pkgs, ... }:
+    let
+      jbr-browser-test = pkgs.callPackage ./jbr-browser-test.nix { };
+    in
+    {
+      services.cage.program = lib.getExe jbr-browser-test;
+      imports = [ ../common/wayland-cage.nix ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit('graphical.target')
+    machine.wait_for_text('CHROME VERSION', timeout=90)
+  '';
+}
diff --git a/nixos/tests/jetbrains-jdk/jbr-browser-test.nix b/nixos/tests/jetbrains-jdk/jbr-browser-test.nix
new file mode 100644
index 000000000000..0078a107ea78
--- /dev/null
+++ b/nixos/tests/jetbrains-jdk/jbr-browser-test.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  jetbrains,
+}:
+
+stdenv.mkDerivation {
+  name = "jbr-browser-test";
+
+  src = ./BrowserTest.java;
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jetbrains.jdk ];
+
+  buildPhase = ''
+    cp $src BrowserTest.java
+    javac BrowserTest.java
+  '';
+
+  installPhase = ''
+    mkdir --parents $out/{lib,bin}
+    cp *.class $out/lib/
+    makeWrapper ${lib.getBin jetbrains.jdk}/bin/java $out/bin/jbr-browser-test \
+      --append-flags "-cp $out/lib BrowserTest"
+  '';
+
+  meta.mainProgram = "jbr-browser-test";
+}
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 59a6704e3103..9808583eddc7 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -1,6 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, testers
+, nixosTests
 , jetbrains
 , jdk
 , git
@@ -152,5 +154,13 @@ jdk.overrideAttrs (oldAttrs: rec {
 
   passthru = oldAttrs.passthru // {
     home = "${jetbrains.jdk}/lib/openjdk";
+    tests = {
+      version = testers.testVersion {
+        package = jetbrains.jdk;
+        command = "java --version";
+        version = javaVersion;
+      };
+      jcef = nixosTests.jetbrains-jdk;
+    };
   };
 })
