From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] doc/java: add tip about hooks, make example generic
Date: Tue, 19 Nov 2024 05:55:28 +0000
Message-ID: <357162.patch.c84c439e5ebb@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162/commits/c84c439e5ebb6c854d048ffb70061b1a18764cc9
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/java.section.md | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index a69f7a16f268..f2a97f0e92ea 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -1,6 +1,6 @@
 # Java {#sec-language-java}
 
-Ant-based Java packages are typically built from source as follows:
+Java packages are typically built from source as follows:
 
 ```nix
 stdenv.mkDerivation {
@@ -12,14 +12,17 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    ant
     jdk
     stripJavaArchivesHook # removes timestamp metadata from jar files
   ];
 
+  # IMPORTANT: See the tip below if your project uses a build system
   buildPhase = ''
     runHook preBuild
-    ant # build the project using ant
+
+    javac com/example/MyProject/*.java
+    jar cf MyProject.jar com/example/MyProject/*.class
+
     runHook postBuild
   '';
 
@@ -27,13 +30,26 @@ stdenv.mkDerivation {
     runHook preInstall
 
     # copy generated jar file(s) to an appropriate location in $out
-    install -Dm644 build/foo.jar $out/share/java/foo.jar
+    install -Dm644 MyProject.jar $out/share/java/MyProject.jar
 
     runHook postInstall
   '';
 }
 ```
 
+::: {.tip}
+Many build systems, such as Ant, Gradle, and Maven, have
+[setup hooks](#ssec-setup-hooks) or builders to make building packages
+easier by automatically setting [the build phase](#build-phase)
+and other phases to common values as appropriate.
+
+For more information about setup hooks for Java build systems, see
+the following sections in the manual:
+* [Gradle](#gradle)
+* [Maven](#maven)
+* [Ant](#ant)
+:::
+
 Note that `jdk` is an alias for the OpenJDK (self-built where available,
 or pre-built via Zulu).
 
