From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/40] DisnixWebService: rename to disnix-web-service
Date: Wed, 12 Jun 2024 04:42:55 +0000
Message-ID: <319219.patch.10ce52a39c8e@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/10ce52a39c8e85b13bda0b90ae473501f7c4bfae
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/di/disnix-web-service/package.nix | 66 +++++++++++++++++++
 .../disnix/DisnixWebService/default.nix       | 66 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 68 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/di/disnix-web-service/package.nix
 delete mode 100644 pkgs/tools/package-management/disnix/DisnixWebService/default.nix

diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
new file mode 100644
index 000000000000..8253221f5940
--- /dev/null
+++ b/pkgs/by-name/di/disnix-web-service/package.nix
@@ -0,0 +1,66 @@
+{ lib, stdenv, fetchFromGitHub, fetchpatch, ant, jdk, xmlstarlet, axis2, dbus_java }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "disnix-web-service";
+  version = "0.10.1";
+
+  src = fetchFromGitHub {
+    owner = "svanderburg";
+    repo = "DisnixWebService";
+    rev = "DisnixWebService-${finalAttrs.version}";
+    hash = "sha256-zcYr2Ytx4pevSthTQLpnQ330wDxN9dWsZA20jbO6PxQ=";
+  };
+
+  patches = [
+    # Correct the DisnixWebService build for compatibility with Axis2 1.8.1
+    # See https://github.com/svanderburg/DisnixWebService/pull/2
+    (fetchpatch {
+      url = "https://github.com/svanderburg/DisnixWebService/commit/cee99c6af744b5dda16728a70ebd2800f61871a0.patch";
+      hash = "sha256-4rSEN8AwivUXUCIUYFBRIoE19jVDv+Vpgakmy8fR06A=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    ant
+    jdk
+    xmlstarlet
+  ];
+
+  env = {
+    PREFIX = "\${env.out}";
+    AXIS2_LIB = "${axis2}/lib";
+    AXIS2_WEBAPP = "${axis2}/webapps/axis2";
+    DBUS_JAVA_LIB = "${dbus_java}/share/java";
+  };
+
+  prePatch = ''
+    # add modificationtime="0" to the <jar> and <war> tasks to achieve reproducibility
+    xmlstarlet ed -L -a "//jar|//war" -t attr -n "modificationtime" -v "0" build.xml
+
+    sed -i -e "s|#JAVA_HOME=|JAVA_HOME=${jdk}|" \
+       -e "s|#AXIS2_LIB=|AXIS2_LIB=${axis2}/lib|" \
+        scripts/disnix-soap-client
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    ant
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ant install
+    runHook postIntall
+  '';
+
+  meta = {
+    description = "SOAP interface and client for Disnix";
+    mainProgram = "disnix-soap-client";
+    homepage = "https://github.com/svanderburg/DisnixWebService";
+    changelog = "https://github.com/svanderburg/DisnixWebService/blob/${finalAttrs.src.rev}/NEWS.txt";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sander ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/package-management/disnix/DisnixWebService/default.nix b/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
deleted file mode 100644
index d11bc0958994..000000000000
--- a/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, ant, jdk, xmlstarlet, axis2, dbus_java }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "DisnixWebService";
-  version = "0.10.1";
-
-  src = fetchFromGitHub {
-    owner = "svanderburg";
-    repo = "DisnixWebService";
-    rev = "DisnixWebService-${finalAttrs.version}";
-    hash = "sha256-zcYr2Ytx4pevSthTQLpnQ330wDxN9dWsZA20jbO6PxQ=";
-  };
-
-  patches = [
-    # Correct the DisnixWebService build for compatibility with Axis2 1.8.1
-    # See https://github.com/svanderburg/DisnixWebService/pull/2
-    (fetchpatch {
-      url = "https://github.com/svanderburg/DisnixWebService/commit/cee99c6af744b5dda16728a70ebd2800f61871a0.patch";
-      hash = "sha256-4rSEN8AwivUXUCIUYFBRIoE19jVDv+Vpgakmy8fR06A=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    ant
-    jdk
-    xmlstarlet
-  ];
-
-  env = {
-    PREFIX = "\${env.out}";
-    AXIS2_LIB = "${axis2}/lib";
-    AXIS2_WEBAPP = "${axis2}/webapps/axis2";
-    DBUS_JAVA_LIB = "${dbus_java}/share/java";
-  };
-
-  prePatch = ''
-    # add modificationtime="0" to the <jar> and <war> tasks to achieve reproducibility
-    xmlstarlet ed -L -a "//jar|//war" -t attr -n "modificationtime" -v "0" build.xml
-
-    sed -i -e "s|#JAVA_HOME=|JAVA_HOME=${jdk}|" \
-       -e "s|#AXIS2_LIB=|AXIS2_LIB=${axis2}/lib|" \
-        scripts/disnix-soap-client
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    ant
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    ant install
-    runHook postIntall
-  '';
-
-  meta = {
-    description = "SOAP interface and client for Disnix";
-    mainProgram = "disnix-soap-client";
-    homepage = "https://github.com/svanderburg/DisnixWebService";
-    changelog = "https://github.com/svanderburg/DisnixWebService/blob/${finalAttrs.src.rev}/NEWS.txt";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sander ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d80b71116867..9ba4040cd869 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -264,6 +264,7 @@ mapAliases ({
   dgsh = throw "'dgsh' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   dhcp = throw "dhcp (ISC DHCP) has been removed from nixpkgs, because it reached its end of life"; # Added 2023-04-04
   dibbler = throw "dibbler was removed because it is not maintained anymore"; # Added 2024-05-14
+  DisnixWebService = disnix-web-service; # Added 2024-06-12
   dnnl = oneDNN; # Added 2020-04-22
   docker-machine = throw "'docker-machine' has been removed, because the upstream project was archived"; # Added 2023-12-27
   docker-machine-kvm = throw "'docker-machine-kvm' has been removed, because 'docker-machine' was archived upstream and removed"; # Added 2023-12-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9405af8ddb0..04e0162158e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39726,7 +39726,7 @@ with pkgs;
 
   disnixos = callPackage ../tools/package-management/disnix/disnixos { };
 
-  DisnixWebService = callPackage ../tools/package-management/disnix/DisnixWebService {
+  disnix-web-service = callPackage ../by-name/di/disnix-web-service/package.nix {
     jdk = jdk8;
   };
 
