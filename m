From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jugglinglab: add jlab CLI tool
Date: Sat, 21 Jun 2025 11:09:50 +0000
Message-ID: <418704.patch.92a749604a52@nixpkgs.nixlore.dev>
In-Reply-To: <418704@nixpkgs.nixlore.dev>
References: <418704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418704/commits/92a749604a5233d197bfbacf4e514571708a6b53
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jugglinglab/cli.patch   | 40 +++++++++++++++++++++++++
 pkgs/by-name/ju/jugglinglab/package.nix |  7 +++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ju/jugglinglab/cli.patch

diff --git a/pkgs/by-name/ju/jugglinglab/cli.patch b/pkgs/by-name/ju/jugglinglab/cli.patch
new file mode 100644
index 000000000000..e87b0592e1df
--- /dev/null
+++ b/pkgs/by-name/ju/jugglinglab/cli.patch
@@ -0,0 +1,40 @@
+diff --git a/src/main/java/jugglinglab/JugglingLab.java b/src/main/java/jugglinglab/JugglingLab.java
+index 1f292b9..c8fe2cb 100644
+--- a/src/main/java/jugglinglab/JugglingLab.java
++++ b/src/main/java/jugglinglab/JugglingLab.java
+@@ -59,11 +59,10 @@ public class JugglingLab {
+         isWindows = osname.startsWith("windows");
+         isLinux = osname.startsWith("linux");
+ 
+-        // Decide on a base directory for file operations. First look for
+-        // working directory set by an enclosing script, which indicates Juggling
+-        // Lab is running from the command line.
+         String working_dir = System.getenv("JL_WORKING_DIR");
+-        isCLI = (working_dir != null);
++        // nixpkgs-specific env-var to simplify the distinction between CLI mode and normal mode
++        String isCLIStr = System.getenv("JL_IS_CLI");
++        isCLI = isCLIStr != null && isCLIStr.equals("1");
+ 
+         if (working_dir == null) {
+             // If not found, then see if there is a base directory set in the
+@@ -107,14 +106,12 @@ public class JugglingLab {
+         // want no command line arguments to run the full application, so that
+         // it launches when the user double-clicks on the jar.
+ 
+-        boolean run_application = true;
+-        String firstarg = null;
+-
+-        if (args.length > 0) {
+-            jlargs = new ArrayList<String>(Arrays.asList(args));
+-            firstarg = jlargs.remove(0).toLowerCase();
+-            run_application = firstarg.equals("start");
+-        }
++        jlargs = new ArrayList<String>(Arrays.asList(args));
++        // We don't use the upstream wrapper script in nixpkgs, which automatically
++        // adds "help" as the first argument when running as a CLI tool
++        if (jlargs.isEmpty()) jlargs.add(isCLI ? "help" : "start");
++        String firstarg = jlargs.remove(0).toLowerCase();
++        boolean run_application = firstarg.equals("start");
+ 
+         if (run_application) {
+             SwingUtilities.invokeLater(new Runnable() {
diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
index a391cac9205b..77130b1dc5d4 100644
--- a/pkgs/by-name/ju/jugglinglab/package.nix
+++ b/pkgs/by-name/ju/jugglinglab/package.nix
@@ -32,6 +32,10 @@ maven.buildMavenPackage rec {
   patches = [
     # make sure mvnHash doesn't change when maven is updated
     ./fix-default-maven-plugin-versions.patch
+
+    # add some nixpkgs specific logic, so that we don't have to use upstream's
+    # wrapper scripts for launching the application in different modes
+    ./cli.patch
   ];
 
   mvnHash = "sha256-1Uzo9nRw+YR/sd7CC9MTPe/lttkRX6BtmcsHaagP1Do=";
@@ -63,6 +67,9 @@ maven.buildMavenPackage rec {
         "''${gappsWrapperArgs[@]}" \
         --add-flags "-Xss2048k -Djava.library.path=$out/lib/ortools-lib" \
         --add-flags "-jar $out/share/jugglinglab/JugglingLab.jar"
+
+    makeWrapper $out/bin/jugglinglab $out/bin/jlab \
+        --set-default JL_IS_CLI 1
   '';
 
   meta = with lib; {
