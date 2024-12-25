From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sonarlint-ls: 3.5.1.75119 -> 3.14.1.75775
Date: Wed, 25 Dec 2024 19:53:12 +0000
Message-ID: <368174.patch.d7f26c354831@nixpkgs.nixlore.dev>
In-Reply-To: <368174@nixpkgs.nixlore.dev>
References: <368174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368174/commits/d7f26c354831659cf91316966fc01ab7289a486c
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarlint-ls/package.nix        | 14 ++++++++++----
 .../sonarlint-ls/sonar-analyzers-versions.patch | 17 +++++++++++++++++
 2 files changed, 27 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/so/sonarlint-ls/sonar-analyzers-versions.patch

diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index 480a0399220a..535d1c472448 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -17,19 +17,25 @@
 
 maven.buildMavenPackage rec {
   pname = "sonarlint-ls";
-  version = "3.5.1.75119";
+  version = "3.14.1.75775";
 
   src = fetchFromGitHub {
     owner = "SonarSource";
     repo = "sonarlint-language-server";
     rev = version;
-    hash = "sha256-6tbuX0wUpqbTyM44e7PqZHL0/XjN8hTFCgfzV+qc1m0=";
+    hash = "sha256-QXBSdXpkhqcvfjihcWwy4oCjTMmbAJRZG1T66sa8T4U=";
   };
 
+  # Replaces unavailable versions with available ones in maven central. Can be
+  # removed again if
+  # https://github.com/SonarSource/sonarlint-language-server/pull/427 is
+  # merged.
+  patches = [ ./sonar-analyzers-versions.patch ];
+
   mvnJdk = jdk17;
-  mvnHash = "sha256-SdRK2lI4cMG6Pp4xhz1pJ2r8bLzyWPueYwoa3M30RRg=";
+  mvnHash = "sha256-SKkOf3f9Ze3Rm6i2uYbFkvSnnEySARvaoiAS1e2kFi0=";
 
-  # disable failing tests which either need network access or are flaky
+  # Disables failing tests which either need network access or are flaky.
   mvnParameters = lib.escapeShellArgs [
     "-Dskip.installnodenpm=true"
     "-Dskip.npm"
diff --git a/pkgs/by-name/so/sonarlint-ls/sonar-analyzers-versions.patch b/pkgs/by-name/so/sonarlint-ls/sonar-analyzers-versions.patch
new file mode 100644
index 000000000000..75eb412f44d6
--- /dev/null
+++ b/pkgs/by-name/so/sonarlint-ls/sonar-analyzers-versions.patch
@@ -0,0 +1,17 @@
+diff --git a/pom.xml b/pom.xml
+index c020fd1..fd4146b 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -34,10 +34,10 @@
+     <sonar.python.version>4.17.0.14845</sonar.python.version>
+     <sonar.html.version>3.16.0.5274</sonar.html.version>
+     <sonar.xml.version>2.10.0.4108</sonar.xml.version>
+-    <sonar.text.version>2.18.0.4812</sonar.text.version>
++    <sonar.text.version>2.18.0.4866</sonar.text.version>
+     <sonar.go.version>1.15.0.4655</sonar.go.version>
+     <sonar.iac.version>1.27.0.9518</sonar.iac.version>
+-    <sonar.csharp.version>10.2.0.103721</sonar.csharp.version>
++    <sonar.csharp.version>10.2.0.105762</sonar.csharp.version>
+     <sonarlint.omnisharp.version>1.25.0.100242</sonarlint.omnisharp.version>
+     <gitRepositoryName>sonarlint-language-server</gitRepositoryName>
+     <!-- Release: enable publication to Bintray -->
