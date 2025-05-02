From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: fix toolchains test
Date: Fri, 02 May 2025 12:54:57 +0000
Message-ID: <403620.patch.7754699a8f3f@nixpkgs.nixlore.dev>
In-Reply-To: <403620@nixpkgs.nixlore.dev>
References: <403620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403620/commits/7754699a8f3fe8c4bf3899101a7d447747c55580
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was incorrectly comparing the full value of the java.version
system property returned by the JVM at runtime with the major version of
the Nix package.

After this change the test does a prefix comparison between the system
property value and the nix package version, e.g. it will check whether
23.0.2+7 (Nix package version) starts with 23.0.2 (system property).

Furthermore the test now logs the expected and actual values in case of
a missmatch.
---
 .../tools/build-managers/gradle/default.nix           | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 65309c7c42de..7d646ba8a258 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -286,7 +286,8 @@ rec {
             tests = {
               toolchains =
                 let
-                  javaVersion = lib.versions.major (lib.getVersion jdk23);
+                  javaVersion = lib.getVersion jdk23;
+                  javaMajorVersion = lib.versions.major javaVersion;
                 in
                 runCommand "detects-toolchains-from-nix-env"
                   {
@@ -302,10 +303,14 @@ rec {
                   }
                   ''
                     cp -a $src/* .
-                    substituteInPlace ./build.gradle --replace-fail '@JAVA_VERSION@' '${javaVersion}'
+                    substituteInPlace ./build.gradle --replace-fail '@JAVA_VERSION@' '${javaMajorVersion}'
                     env GRADLE_USER_HOME=$TMPDIR/gradle org.gradle.native.dir=$TMPDIR/native \
                     gradle run --no-daemon --quiet --console plain > $out
-                    test "$(<$out)" = "${javaVersion}"
+                    actual="$(<$out)"
+                    if [[ "${javaVersion}" != "$actual"* ]]; then
+                      echo "Error: Expected '${javaVersion}', to start with '$actual'" >&2
+                      exit 1
+                    fi
                   '';
             } // gradle.tests;
           }
