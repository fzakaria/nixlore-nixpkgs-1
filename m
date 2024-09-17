From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] axis2: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:21 +0000
Message-ID: <342625.patch.63f137ac3faa@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/63f137ac3faa8ac20fba1e12d855102ba94640eb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/axis2/package.nix          | 56 ++++++++++++++++++++++
 pkgs/servers/http/tomcat/axis2/default.nix | 56 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/ax/axis2/package.nix
 delete mode 100644 pkgs/servers/http/tomcat/axis2/default.nix

diff --git a/pkgs/by-name/ax/axis2/package.nix b/pkgs/by-name/ax/axis2/package.nix
new file mode 100644
index 000000000000..adb305f3100e
--- /dev/null
+++ b/pkgs/by-name/ax/axis2/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  ant,
+  fetchurl,
+  jdk,
+  nixosTests,
+  stripJavaArchivesHook,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "axis2";
+  version = "1.8.2";
+
+  src = fetchurl {
+    url = "mirror://apache/axis/axis2/java/core/${finalAttrs.version}/axis2-${finalAttrs.version}-bin.zip";
+    hash = "sha256-oilPVFFpl3F61nVDxcYx/bc81FopS5fzoIdXzeP8brk=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk
+    stripJavaArchivesHook
+    unzip
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ant -f webapp
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/axis2.war -t $out/webapps
+    unzip $out/webapps/axis2.war -d $out/webapps/axis2
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) tomcat;
+  };
+
+  meta = {
+    description = "Web Services / SOAP / WSDL engine, the successor to the widely used Apache Axis SOAP stack";
+    homepage = "https://axis.apache.org/axis2/java/core/";
+    changelog = "https://axis.apache.org/axis2/java/core/release-notes/${finalAttrs.version}.html";
+    maintainers = [ lib.maintainers.anthonyroussel ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/servers/http/tomcat/axis2/default.nix b/pkgs/servers/http/tomcat/axis2/default.nix
deleted file mode 100644
index 771a38376fa9..000000000000
--- a/pkgs/servers/http/tomcat/axis2/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  ant,
-  jdk,
-  stripJavaArchivesHook,
-  unzip,
-  nixosTests,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "axis2";
-  version = "1.8.2";
-
-  src = fetchurl {
-    url = "mirror://apache/axis/axis2/java/core/${finalAttrs.version}/axis2-${finalAttrs.version}-bin.zip";
-    hash = "sha256-oilPVFFpl3F61nVDxcYx/bc81FopS5fzoIdXzeP8brk=";
-  };
-
-  nativeBuildInputs = [
-    ant
-    jdk
-    stripJavaArchivesHook
-    unzip
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    ant -f webapp
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 dist/axis2.war -t $out/webapps
-    unzip $out/webapps/axis2.war -d $out/webapps/axis2
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) tomcat;
-  };
-
-  meta = {
-    description = "Web Services / SOAP / WSDL engine, the successor to the widely used Apache Axis SOAP stack";
-    homepage = "https://axis.apache.org/axis2/java/core/";
-    changelog = "https://axis.apache.org/axis2/java/core/release-notes/${finalAttrs.version}.html";
-    maintainers = [ lib.maintainers.anthonyroussel ];
-    platforms = lib.platforms.unix;
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29fa719a02ce..1d6ba63c43ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25554,8 +25554,6 @@ with pkgs;
     matomo_5
     matomo-beta;
 
-  axis2 = callPackage ../servers/http/tomcat/axis2 { };
-
   inherit (callPackages ../servers/unifi { })
     unifi7
     unifi8;
