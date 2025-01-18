From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: fix build on gradle 8.12
Date: Sat, 18 Jan 2025 03:03:28 +0000
Message-ID: <374706.patch.8308da21f713@nixpkgs.nixlore.dev>
In-Reply-To: <374706@nixpkgs.nixlore.dev>
References: <374706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374706/commits/8308da21f713d099a6e31a0d7bfb26dc45994c54
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra/0004-Fix-build-on-Gradle-8.12.patch      | 13 +++++++++++++
 pkgs/tools/security/ghidra/build.nix                |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/0004-Fix-build-on-Gradle-8.12.patch

diff --git a/pkgs/tools/security/ghidra/0004-Fix-build-on-Gradle-8.12.patch b/pkgs/tools/security/ghidra/0004-Fix-build-on-Gradle-8.12.patch
new file mode 100644
index 000000000000..2d1e9f77bf95
--- /dev/null
+++ b/pkgs/tools/security/ghidra/0004-Fix-build-on-Gradle-8.12.patch
@@ -0,0 +1,13 @@
+diff --git a/gradle/hasPythonPackage.gradle b/gradle/hasPythonPackage.gradle
+index 2d83cf0cd3..8f3205f9ff 100644
+--- a/gradle/hasPythonPackage.gradle
++++ b/gradle/hasPythonPackage.gradle
+@@ -44,7 +44,7 @@ task buildPyPackage {
+ 	doLast {
+ 		File setuptools = project(":Debugger-rmi-trace").findPyDep(".")
+ 		exec {
+-			workingDir { "build/pypkg" }
++			workingDir { file("build/pypkg") }
+ 			commandLine	rootProject.PYTHON3, "-m", "pip"
+ 			args "wheel", "-w", "dist/", "--no-index", "--no-deps"
+ 			args "-f", setuptools
diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 8396db783a02..e079283c9162 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -52,6 +52,10 @@ let
 
     # Remove build dates from output filenames for easier reference
     ./0003-Remove-build-datestamp.patch
+
+    # Fix build on Gradle 8.12
+    # Upstream: https://github.com/NationalSecurityAgency/ghidra/commit/20285e267d110cfa585676dfd40804a59031598b
+    ./0004-Fix-build-on-Gradle-8.12.patch
   ];
 
   postPatch = ''
