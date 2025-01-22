From: "Nathan Jaremko" <nathan@jaremko.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: do not include udev on Mac (#374559)
Date: Wed, 22 Jan 2025 19:59:00 +0000
Message-ID: <375915.patch.7074647e3c1d@nixpkgs.nixlore.dev>
In-Reply-To: <375915@nixpkgs.nixlore.dev>
References: <375915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375915/commits/7074647e3c1df9a3fb4224fba4c80c43126a9906
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not include udev in the gradle derivation on mac

(cherry picked from commit 83972e4ab98a6e66c65fa904b16ca702a58390e7)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 80724fff7b78..52de67cc09ae 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -92,7 +92,9 @@ rec {
           };
           varDefs = concatStringsSep "\n" (map (x: "  --set ${x} \\")
             ([ "JAVA_HOME ${java}" ] ++ toolchain.varDefs));
-          jnaLibraryPath = lib.makeLibraryPath [ udev ];
+          jnaLibraryPath = if stdenv.hostPlatform.isLinux then lib.makeLibraryPath [ udev ] else "";
+          jnaFlag =
+            if stdenv.hostPlatform.isLinux then "--add-flags \"-Djna.library.path=${jnaLibraryPath}\"" else "";
         in ''
           mkdir -pv $out/lib/gradle/
           cp -rv lib/ $out/lib/gradle/
@@ -101,7 +103,7 @@ rec {
           test -f $gradle_launcher_jar
           makeWrapper ${java}/bin/java $out/bin/gradle \
             ${varDefs}
-            --add-flags "-Djna.library.path=${jnaLibraryPath}" \
+            ${jnaFlag} \
             --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain${toolchain.property}"
         '';
 
@@ -132,7 +134,7 @@ rec {
         # Gradle will refuse to start without _both_ 5 and 6 versions of ncurses.
         echo ${ncurses5} >> $out/nix-support/manual-runtime-dependencies
         echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies
-        echo ${udev} >> $out/nix-support/manual-runtime-dependencies
+        ${lib.optionalString stdenv.hostPlatform.isLinux "echo ${udev} >> $out/nix-support/manual-runtime-dependencies"}
       '';
 
       passthru.tests = {
