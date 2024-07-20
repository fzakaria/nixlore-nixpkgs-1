From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] h2: move to pkgs/by-name
Date: Sat, 20 Jul 2024 08:44:05 +0000
Message-ID: <328617.patch.85a9da1d7e25@nixpkgs.nixlore.dev>
In-Reply-To: <328617@nixpkgs.nixlore.dev>
References: <328617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328617/commits/85a9da1d7e25fcb8f44886e5ddd6933f856a0512
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2/package.nix  | 63 +++++++++++++++++++++++++++++++++
 pkgs/servers/h2/default.nix     | 63 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/h2/h2/package.nix
 delete mode 100644 pkgs/servers/h2/default.nix

diff --git a/pkgs/by-name/h2/h2/package.nix b/pkgs/by-name/h2/h2/package.nix
new file mode 100644
index 000000000000..5398d1eef0c5
--- /dev/null
+++ b/pkgs/by-name/h2/h2/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchFromGitHub,
+  jre,
+  lib,
+  makeWrapper,
+  maven,
+  nix-update-script,
+}:
+
+maven.buildMavenPackage rec {
+  pname = "h2";
+  version = "2.3.230";
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "h2database";
+    repo = "h2database";
+    rev = "refs/tags/version-${version}";
+    hash = "sha256-zF33xqsTIXSdOSqBeX/uuEdi36btn6gS/fmbxcgsSpg=";
+  };
+
+  mvnParameters = "-f h2/pom.xml";
+  mvnHash = "sha256-ue1X0fswi3C9uqJ/cVCf/qd2XStMve1k1qA+IsREOGk=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  doCheck = false;
+
+  installPhase = ''
+    mkdir -p $out/share/java
+    install -Dm644 h2/target/h2-${version}.jar $out/share/java
+
+    makeWrapper ${jre}/bin/java $out/bin/h2 \
+      --add-flags "-cp \"$out/share/java/h2-${version}.jar:\$H2DRIVERS:\$CLASSPATH\" org.h2.tools.Console"
+
+    mkdir -p $doc/share/doc/h2
+    cp -r h2/src/docsrc/* $doc/share/doc/h2
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^version-([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Java SQL database";
+    homepage = "https://h2database.com/html/main.html";
+    changelog = "https://h2database.com/html/changelog.html";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      mahe
+      anthonyroussel
+    ];
+    mainProgram = "h2";
+  };
+}
diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
deleted file mode 100644
index 5398d1eef0c5..000000000000
--- a/pkgs/servers/h2/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  fetchFromGitHub,
-  jre,
-  lib,
-  makeWrapper,
-  maven,
-  nix-update-script,
-}:
-
-maven.buildMavenPackage rec {
-  pname = "h2";
-  version = "2.3.230";
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "h2database";
-    repo = "h2database";
-    rev = "refs/tags/version-${version}";
-    hash = "sha256-zF33xqsTIXSdOSqBeX/uuEdi36btn6gS/fmbxcgsSpg=";
-  };
-
-  mvnParameters = "-f h2/pom.xml";
-  mvnHash = "sha256-ue1X0fswi3C9uqJ/cVCf/qd2XStMve1k1qA+IsREOGk=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  doCheck = false;
-
-  installPhase = ''
-    mkdir -p $out/share/java
-    install -Dm644 h2/target/h2-${version}.jar $out/share/java
-
-    makeWrapper ${jre}/bin/java $out/bin/h2 \
-      --add-flags "-cp \"$out/share/java/h2-${version}.jar:\$H2DRIVERS:\$CLASSPATH\" org.h2.tools.Console"
-
-    mkdir -p $doc/share/doc/h2
-    cp -r h2/src/docsrc/* $doc/share/doc/h2
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^version-([0-9.]+)$"
-    ];
-  };
-
-  meta = {
-    description = "Java SQL database";
-    homepage = "https://h2database.com/html/main.html";
-    changelog = "https://h2database.com/html/changelog.html";
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      mahe
-      anthonyroussel
-    ];
-    mainProgram = "h2";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2018bdc1ec2..eec1f3abfd3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8702,8 +8702,6 @@ with pkgs;
 
   hans = callPackage ../tools/networking/hans { };
 
-  h2 = callPackage ../servers/h2 { };
-
   haproxy = callPackage ../tools/networking/haproxy { };
 
   hackertyper = callPackage ../tools/misc/hackertyper { };
