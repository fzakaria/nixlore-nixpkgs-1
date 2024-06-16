From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disnix-web-service: rename from DisnixWebService
Date: Sun, 16 Jun 2024 14:10:41 +0000
Message-ID: <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
In-Reply-To: <320264@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264/commits/46a43b3dc448a120d4bac6b80ce8e3b7e192916c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/disnix.nix        |  6 +-
 pkgs/by-name/di/DisnixWebService/package.nix  | 77 -------------------
 .../by-name/di/disnix-web-service/package.nix | 77 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 81 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/di/DisnixWebService/package.nix
 create mode 100644 pkgs/by-name/di/disnix-web-service/package.nix

diff --git a/nixos/modules/services/misc/disnix.nix b/nixos/modules/services/misc/disnix.nix
index 18d1023902b5..1b6eb94a5643 100644
--- a/nixos/modules/services/misc/disnix.nix
+++ b/nixos/modules/services/misc/disnix.nix
@@ -50,7 +50,7 @@ in
     environment.systemPackages = [
       pkgs.disnix
     ]
-    ++ lib.optional cfg.useWebServiceInterface pkgs.DisnixWebService;
+    ++ lib.optional cfg.useWebServiceInterface pkgs.disnix-web-service;
     environment.variables.PATH = lib.optionals cfg.enableProfilePath (
       map (profileName: "/nix/var/nix/profiles/disnix/${profileName}/bin") cfg.profiles
     );
@@ -63,9 +63,9 @@ in
     services.tomcat.extraGroups = [ "disnix" ];
     services.tomcat.javaOpts = "${lib.optionalString cfg.useWebServiceInterface "-Djava.library.path=${pkgs.libmatthew_java}/lib/jni"} ";
     services.tomcat.sharedLibs =
-      lib.optional cfg.useWebServiceInterface "${pkgs.DisnixWebService}/share/java/DisnixConnection.jar"
+      lib.optional cfg.useWebServiceInterface "${pkgs.disnix-web-service}/share/java/DisnixConnection.jar"
       ++ lib.optional cfg.useWebServiceInterface "${pkgs.dbus_java}/share/java/dbus.jar";
-    services.tomcat.webapps = lib.optional cfg.useWebServiceInterface pkgs.DisnixWebService;
+    services.tomcat.webapps = lib.optional cfg.useWebServiceInterface pkgs.disnix-web-service;
 
     users.groups.disnix.gid = config.ids.gids.disnix;
 
diff --git a/pkgs/by-name/di/DisnixWebService/package.nix b/pkgs/by-name/di/DisnixWebService/package.nix
deleted file mode 100644
index 447b18f5281c..000000000000
--- a/pkgs/by-name/di/DisnixWebService/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  ant,
-  jdk8,
-  xmlstarlet,
-  axis2,
-  dbus_java,
-}:
-let
-  jdk = jdk8;
-in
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
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "SOAP interface and client for Disnix";
-    mainProgram = "disnix-soap-client";
-    homepage = "https://github.com/svanderburg/DisnixWebService";
-    changelog = "https://github.com/svanderburg/DisnixWebService/blob/${finalAttrs.src.rev}/NEWS.txt";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
new file mode 100644
index 000000000000..a46a2e266d25
--- /dev/null
+++ b/pkgs/by-name/di/disnix-web-service/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  ant,
+  jdk8,
+  xmlstarlet,
+  axis2,
+  dbus_java,
+}:
+let
+  jdk = jdk8;
+in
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
+    PREFIX = placeholder "out";
+    AXIS2_LIB = "${axis2}/lib";
+    AXIS2_WEBAPP = "${axis2}/webapps/axis2";
+    DBUS_JAVA_LIB = "${dbus_java}/share/java";
+  };
+
+  prePatch = ''
+    # add modificationtime="0" to the <jar> and <war> tasks to achieve reproducibility
+    xmlstarlet ed -L -a "//jar|//war" -t attr -n "modificationtime" -v "0" build.xml
+
+    substituteInPlace scripts/disnix-soap-client \
+      --replace-fail "#JAVA_HOME=" ${lib.escapeShellArg "JAVA_HOME=${jdk}"} \
+      --replace-fail "#AXIS2_LIB=" "AXIS2_LIB=$AXIS2_LIB"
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
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "SOAP interface and client for Disnix";
+    mainProgram = "disnix-soap-client";
+    homepage = "https://github.com/svanderburg/DisnixWebService";
+    changelog = "https://github.com/svanderburg/DisnixWebService/blob/${finalAttrs.src.rev}/NEWS.txt";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e2e2d54edcce..dec077fe4dd3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -538,6 +538,7 @@ mapAliases {
   devdocs-desktop = throw "'devdocs-desktop' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-06-11
   dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
   discord-screenaudio = throw "discord-screenaudio has been removed because it was archived upstream. Use vesktop instead."; # added 2025-11-29
+  DisnixWebService = warnAlias "'DisnixWebService' has been renamed to 'disnix-web-service'" disnix-web-service; # Added 2026-01-14
   dleyna-connector-dbus = throw "'dleyna-connector-dbus' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-core = throw "'dleyna-core' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
