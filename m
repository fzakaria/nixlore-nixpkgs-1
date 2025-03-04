From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exist-db: init at 6.3.0
Date: Tue, 04 Mar 2025 10:32:01 +0000
Message-ID: <386980.patch.26ce5e686e9a@nixpkgs.nixlore.dev>
In-Reply-To: <386980@nixpkgs.nixlore.dev>
References: <386980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386980/commits/26ce5e686e9a1c2af0d726a8f94e96caee0b048f
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ex/exist-db/fix-exist-parent.patch        | 13 +++
 pkgs/by-name/ex/exist-db/package.nix          | 84 +++++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/ex/exist-db/fix-exist-parent.patch
 create mode 100644 pkgs/by-name/ex/exist-db/package.nix

diff --git a/pkgs/by-name/ex/exist-db/fix-exist-parent.patch b/pkgs/by-name/ex/exist-db/fix-exist-parent.patch
new file mode 100644
index 000000000000..f8a24590ace7
--- /dev/null
+++ b/pkgs/by-name/ex/exist-db/fix-exist-parent.patch
@@ -0,0 +1,13 @@
+diff --git a/exist-parent/pom.xml b/exist-parent/pom.xml
+index 870649fedc..881cde28c1 100644
+--- a/exist-parent/pom.xml
++++ b/exist-parent/pom.xml
+@@ -27,7 +27,7 @@
+ 
+     <groupId>org.exist-db</groupId>
+     <artifactId>exist-parent</artifactId>
+-    <version>6.3.0</version>
++    <version>6.3.0-SNAPSHOT</version>
+     <packaging>pom</packaging>
+ 
+     <name>eXist-db Parent</name>
diff --git a/pkgs/by-name/ex/exist-db/package.nix b/pkgs/by-name/ex/exist-db/package.nix
new file mode 100644
index 000000000000..9f3ff90d779d
--- /dev/null
+++ b/pkgs/by-name/ex/exist-db/package.nix
@@ -0,0 +1,84 @@
+{
+  fetchFromGitHub,
+  git,
+  jdk11_headless,
+  makeWrapper,
+  lib,
+  maven,
+}:
+let
+  jdk = jdk11_headless;
+  jre = jdk11_headless;
+  initGit = ''
+    git init .
+    git config set user.email nobody@localhost
+    git config set user.name nobody
+    git add README
+    git commit -m 'Initial commit'
+  '';
+in
+maven.buildMavenPackage rec {
+  pname = "exist-db";
+  version = "6.3.0";
+
+  src = fetchFromGitHub {
+    owner = "eXist-db";
+    repo = "exist";
+    tag = "eXist-${version}";
+    hash = "sha256-NdE15sS/U8ae17JUV+YplYnZuzaa0ZCqyxgj8oAq9uk=";
+    leaveDotGit = true;
+  };
+
+  patches = [
+    ./fix-exist-parent.patch
+  ];
+
+  mvnHash = "sha256-dp9fxjSS38WITnZEoQU5HKUT/Ntidh8Xv49z1bEP3hE=";
+  mvnJdk = jdk;
+  mvnFetchExtraArgs = {
+    dontConfigure = true;
+    buildOffline = false;
+    preBuild = initGit;
+  };
+
+  buildOffline = false;
+  preBuild = initGit;
+
+  doCheck = false;
+
+  nativeBuildInputs = [
+    makeWrapper
+    git
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv exist-distribution/target/exist-distribution-${version}-dir/{autodeploy,bin,etc,lib} $out
+
+    substituteInPlace "$out/etc/conf.xml" \
+      --replace-fail '"../data"' '"/var/lib/exist-db/data"'
+    substituteInPlace "$out/etc/jetty/standard.enabled-jetty-configs" \
+      --replace-fail 'jetty-requestlog.xml' '#jetty-requestlog.xml'
+
+    for script in $out/bin/*.sh; do
+      makeWrapper $script ''${script%.sh} \
+        --prefix JAVA_HOME : ${jre.home}
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Native XML Database and Application Platform";
+    longDescription = ''
+      High-performance open source native XML (NoSQL document) database
+      and application platform built entirely around XML technologies.
+    '';
+    homepage = "https://exist-db.org/";
+    license = lib.licenses.lgpl21;
+    platforms = with lib.platforms; unix ++ windows;
+    maintainers = with lib.maintainers; [ afh ];
+  };
+}
