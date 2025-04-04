From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Improve matching the Java version
Date: Fri, 04 Apr 2025 08:49:03 +0000
Message-ID: <395965.patch.6901ff202614@nixpkgs.nixlore.dev>
In-Reply-To: <395965@nixpkgs.nixlore.dev>
References: <395965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395965/commits/6901ff202614d42ede333c29b0f0a913f0756caf
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Olli Helenius <liff@iki.fi>
---
 pkgs/development/tools/build-managers/gradle/default.nix        | 2 +-
 .../gradle/tests/toolchains/src/main/java/Main.java             | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 1fc85c05e0eb..2540f210d423 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -307,7 +307,7 @@ rec {
                     substituteInPlace ./build.gradle --replace-fail '@JAVA_VERSION@' '${javaVersion}'
                     env GRADLE_USER_HOME=$TMPDIR/gradle org.gradle.native.dir=$TMPDIR/native \
                     gradle run --no-daemon --quiet --console plain > $out
-                    grep -q "JAVA_VERSION: ${javaVersion}" $out || exit 1
+                    test "$(<$out)" = "${javaVersion}"
                   '';
             } // gradle.tests;
           }
diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchains/src/main/java/Main.java b/pkgs/development/tools/build-managers/gradle/tests/toolchains/src/main/java/Main.java
index 02a213d9fd1b..3ddc68e6ba3f 100644
--- a/pkgs/development/tools/build-managers/gradle/tests/toolchains/src/main/java/Main.java
+++ b/pkgs/development/tools/build-managers/gradle/tests/toolchains/src/main/java/Main.java
@@ -1,5 +1,5 @@
 public class Main {
     public static void main(String[] args) {
-        System.out.println("JAVA_VERSION: " + System.getProperty("java.version"));
+        System.out.println(System.getProperty("java.version"));
     }
 }
