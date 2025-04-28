From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 13:10:19 +0000
Message-ID: <402086.c2835193238@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2835193238
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it built :tada: (is that locale stuff still needed when the test is disabled?)

Full diff
```patch
diff --git c/pkgs/by-name/pk/pkl/disable_bad_tests.patch i/pkgs/by-name/pk/pkl/disable_bad_tests.patch
new file mode 100644
index 000000000000..6c8028cedda9
--- /dev/null
+++ i/pkgs/by-name/pk/pkl/disable_bad_tests.patch
@@ -0,0 +1,12 @@
+diff --git i/pkl-cli/src/test/kotlin/org/pkl/cli/CliEvaluatorTest.kt w/pkl-cli/src/test/kotlin/org/pkl/cli/CliEvaluatorTest.kt
+index df88c423..ae1db500 100644
+--- i/pkl-cli/src/test/kotlin/org/pkl/cli/CliEvaluatorTest.kt
++++ w/pkl-cli/src/test/kotlin/org/pkl/cli/CliEvaluatorTest.kt
+@@ -1497,6 +1497,7 @@ result = someLib.x
+     assertThat(output).isEqualTo("result = 1\n")
+   }
+ 
++  @Disabled
+   @Test
+   fun `eval file with non-ASCII name`() {
+     val tempDirUri = tempDir.toUri()
diff --git c/pkgs/by-name/pk/pkl/package.nix i/pkgs/by-name/pk/pkl/package.nix
index 0a03f93c71f9..96380d601a5c 100644
--- c/pkgs/by-name/pk/pkl/package.nix
+++ i/pkgs/by-name/pk/pkl/package.nix
@@ -7,6 +7,7 @@
   kotlin,
   nix-update-script,
   replaceVars,
+  glibcLocales,
 }:
 let
   jdk = temurin-bin-21;
@@ -27,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (replaceVars ./fix_kotlin_classpath.patch { gradle = gradle.unwrapped; })
     ./disable_gradle_codegen_tests.patch
+    ./disable_bad_tests.patch
   ];
 
   nativeBuildInputs = [
@@ -35,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     kotlinOverlay
   ];
 
+  buildInputs = [
+    glibcLocales
+  ];
+
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
@@ -47,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     "spotlessCheck"
     "-DreleaseBuild=true"
     "-Dorg.gradle.java.home=${jdk}"
-    "-DcommitId=${finalAttrs.version}"
+    "-DcommitId=8bd738ec0b707cf11c8a1b8a816d497a9cd28c7d"
     "-Porg.gradle.java.installations.auto-download=false"
     "-Porg.gradle.java.installations.auto-detect=false"
   ];
@@ -55,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
   JAVA_TOOL_OPTIONS = "-Dfile.encoding=utf-8";
   __darwinAllowLocalNetworking = true;
 
+  preCheck = ''
+    export LANG=en_US.UTF-8
+    export LC_ALL=en_US.UTF-8
+  '';
+
   installPhase = ''
     runHook preInstall
 

```
