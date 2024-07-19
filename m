From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 19 Jul 2024 23:00:35 +0000
Message-ID: <286658.c2240526091@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-2240526091
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the build:

```diff
diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index 1142728572e0..3c8a8a1e4e32 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -14,13 +14,24 @@ stdenv.mkDerivation rec {
     owner = "apple";
     repo = "pkl";
     rev = version;
-    sha256 = "sha256-9YXccQloPxGekkR78tvkWKCmB9wXzL7iFkRL4yLQVZQ=";
+    sha256 = "sha256-Q7B6DRKmgysba+VhvKiTE98UA52i6UUfsvk3Tl/2Rqg=";
+    # the build needs the commit id, replace it in postFetch and remove .git manually
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      export commit_id=$(git rev-parse --short HEAD)
+      cp ${./set_commit_id.patch} set_commit_id.patch
+      chmod +w set_commit_id.patch
+      substituteAllInPlace set_commit_id.patch
+      git apply set_commit_id.patch
+      rm set_commit_id.patch
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
   };
 
   nativeBuildInputs = [
     git
     gradle
-    jdk17
   ];
 
   buildInputs = [
@@ -34,9 +45,13 @@ stdenv.mkDerivation rec {
 
   __darwinAllowLocalNetworking = true;
 
-  gradleFlags = [ "-Dfile.encoding=utf-8" ];
+  gradleFlags = [
+    "-x" "spotlessCheck"
+    "-DreleaseBuild=true"
+    "-Dorg.gradle.java.home=${jdk17}"
+  ];
 
-  gradleBuildTask = "build";
+  JAVA_TOOL_OPTIONS = "-Dfile.encoding=utf-8";
 
   doCheck = false;
 
@@ -52,6 +67,10 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ rafaelrc ];
     mainProgram = "pkl";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # mitm cache
+    ];
   };
 }
 
diff --git a/pkgs/by-name/pk/pkl/set_commit_id.patch b/pkgs/by-name/pk/pkl/set_commit_id.patch
new file mode 100644
index 000000000000..081a523c579a
--- /dev/null
+++ b/pkgs/by-name/pk/pkl/set_commit_id.patch
@@ -0,0 +1,20 @@
+diff --git a/buildSrc/src/main/kotlin/BuildInfo.kt b/buildSrc/src/main/kotlin/BuildInfo.kt
+index 0264375..dfabed1 100644
+--- a/buildSrc/src/main/kotlin/BuildInfo.kt
++++ b/buildSrc/src/main/kotlin/BuildInfo.kt
+@@ -87,14 +87,7 @@ open class BuildInfo(project: Project) {
+   val commitId: String by lazy {
+     // only run command once per build invocation
+     if (project === project.rootProject) {
+-      val process = ProcessBuilder()
+-        .command("git", "rev-parse", "--short", "HEAD")
+-        .directory(project.rootDir)
+-        .start()
+-      process.waitFor().also { exitCode ->
+-        if (exitCode == -1) throw RuntimeException(process.errorStream.reader().readText())
+-      }
+-      process.inputStream.reader().readText().trim()
++      "@commit_id@"
+     } else {
+       project.rootProject.extensions.getByType(BuildInfo::class.java).commitId
+     }
```

You will also need to patch the binary so it points to the correct jre.

The tests might require further workarounds to run though.
