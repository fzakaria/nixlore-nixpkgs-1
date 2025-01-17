From: "Nathan Jaremko" <nathan.jaremko@getcensus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Do not include udev in the gradle derivation on mac
Date: Fri, 17 Jan 2025 14:33:52 +0000
Message-ID: <374559.patch.68ed2a31d63d@nixpkgs.nixlore.dev>
In-Reply-To: <374559@nixpkgs.nixlore.dev>
References: <374559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374559/commits/68ed2a31d63d32070327ece6d0099489ce5c6c80
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index ea87dd8e7a3f..a38555846362 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -99,7 +99,9 @@ rec {
           varDefs = concatStringsSep "\n" (
             map (x: "  --set ${x} \\") ([ "JAVA_HOME ${java}" ] ++ toolchain.varDefs)
           );
-          jnaLibraryPath = lib.makeLibraryPath [ udev ];
+          jnaLibraryPath = if stdenv.hostPlatform.isLinux then lib.makeLibraryPath [ udev ] else "";
+          jnaFlag =
+            if stdenv.hostPlatform.isLinux then "--add-flags \"-Djna.library.path=${jnaLibraryPath}\"" else "";
         in
         ''
           mkdir -pv $out/lib/gradle/
@@ -109,7 +111,7 @@ rec {
           test -f $gradle_launcher_jar
           makeWrapper ${java}/bin/java $out/bin/gradle \
             ${varDefs}
-            --add-flags "-Djna.library.path=${jnaLibraryPath}" \
+            ${jnaFlag} \
             --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain${toolchain.property}"
         '';
 
@@ -157,7 +159,7 @@ rec {
           # Gradle will refuse to start without _both_ 5 and 6 versions of ncurses.
           echo ${ncurses5} >> $out/nix-support/manual-runtime-dependencies
           echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies
-          echo ${udev} >> $out/nix-support/manual-runtime-dependencies
+          ${lib.optionalString stdenv.hostPlatform.isLinux "echo ${udev} >> $out/nix-support/manual-runtime-dependencies"}
         '';
 
       passthru.tests = {
