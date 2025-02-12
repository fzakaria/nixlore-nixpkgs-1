From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gradle: add support for the new file-events library format
Date: Wed, 12 Feb 2025 16:06:20 +0000
Message-ID: <381494.patch.bab8375f09b4@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494/commits/bab8375f09b4ff4228762563f7bd404d90fdc2e1
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd6a44e1b73455c5abe91482e57e10609853c904)
---
 .../tools/build-managers/gradle/default.nix      | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index b236b1ab91b3..86f469935b96 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -120,6 +120,7 @@ rec {
       fixupPhase =
         let
           arch = if stdenv.hostPlatform.is64bit then "amd64" else "i386";
+          newFileEvents = toString (lib.versionAtLeast version "8.12");
         in
         ''
           . ${./patching.sh}
@@ -139,10 +140,17 @@ rec {
 
           # The file-events library _seems_ to follow the native-platform version, but
           # we won’t assume that.
-          fileEventsVersion="$(extractVersion file-events $out/lib/gradle/lib/file-events-*.jar)"
-          autoPatchelfInJar \
-            $out/lib/gradle/lib/file-events-linux-${arch}-''${fileEventsVersion}.jar \
-            "${lib.getLib stdenv.cc.cc}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ]}"
+          if [ -n "${newFileEvents}" ]; then
+            fileEventsVersion="$(extractVersion gradle-fileevents $out/lib/gradle/lib/gradle-fileevents-*.jar)"
+            autoPatchelfInJar \
+              $out/lib/gradle/lib/gradle-fileevents-''${fileEventsVersion}.jar \
+              "${lib.getLib stdenv.cc.cc}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ]}"
+          else
+            fileEventsVersion="$(extractVersion file-events $out/lib/gradle/lib/file-events-*.jar)"
+            autoPatchelfInJar \
+              $out/lib/gradle/lib/file-events-linux-${arch}-''${fileEventsVersion}.jar \
+              "${lib.getLib stdenv.cc.cc}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ]}"
+          fi
 
           # The scanner doesn't pick up the runtime dependency in the jar.
           # Manually add a reference where it will be found.
