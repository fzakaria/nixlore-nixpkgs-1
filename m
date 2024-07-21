From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] keycloak: move to pkgs/by-name
Date: Sun, 21 Jul 2024 19:54:53 +0000
Message-ID: <328977.patch.64cda6c7bd30@nixpkgs.nixlore.dev>
In-Reply-To: <328977@nixpkgs.nixlore.dev>
References: <328977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328977/commits/64cda6c7bd30a32a558c660874f5494bcdbd2100
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/all-plugins.nix      | 25 ++++++
 pkgs/by-name/ke/keycloak/config_vars.patch    | 15 ++++
 .../ke/keycloak/keycloak-discord/default.nix  | 31 +++++++
 .../keycloak/keycloak-metrics-spi/default.nix | 33 +++++++
 .../keycloak-restrict-client-auth/default.nix | 28 ++++++
 pkgs/by-name/ke/keycloak/package.nix          | 90 +++++++++++++++++++
 .../ke/keycloak/scim-for-keycloak/default.nix | 33 +++++++
 .../default.nix                               | 32 +++++++
 pkgs/servers/keycloak/all-plugins.nix         | 25 ------
 pkgs/servers/keycloak/config_vars.patch       | 15 ----
 pkgs/servers/keycloak/default.nix             | 90 -------------------
 .../keycloak/keycloak-discord/default.nix     | 31 -------
 .../keycloak/keycloak-metrics-spi/default.nix | 33 -------
 .../keycloak-restrict-client-auth/default.nix | 28 ------
 .../keycloak/scim-for-keycloak/default.nix    | 33 -------
 .../default.nix                               | 32 -------
 pkgs/top-level/all-packages.nix               |  2 -
 17 files changed, 287 insertions(+), 289 deletions(-)
 create mode 100644 pkgs/by-name/ke/keycloak/all-plugins.nix
 create mode 100644 pkgs/by-name/ke/keycloak/config_vars.patch
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
 create mode 100644 pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
 create mode 100644 pkgs/by-name/ke/keycloak/package.nix
 create mode 100644 pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
 create mode 100644 pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
 delete mode 100644 pkgs/servers/keycloak/all-plugins.nix
 delete mode 100644 pkgs/servers/keycloak/config_vars.patch
 delete mode 100644 pkgs/servers/keycloak/default.nix
 delete mode 100644 pkgs/servers/keycloak/keycloak-discord/default.nix
 delete mode 100644 pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
 delete mode 100644 pkgs/servers/keycloak/keycloak-restrict-client-auth/default.nix
 delete mode 100644 pkgs/servers/keycloak/scim-for-keycloak/default.nix
 delete mode 100644 pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
new file mode 100644
index 000000000000..2e4c97ea1cec
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -0,0 +1,25 @@
+{ callPackage, fetchMavenArtifact }:
+
+{
+  scim-for-keycloak = callPackage ./scim-for-keycloak {};
+  scim-keycloak-user-storage-spi = callPackage ./scim-keycloak-user-storage-spi {};
+  keycloak-discord = callPackage ./keycloak-discord {};
+  keycloak-metrics-spi = callPackage ./keycloak-metrics-spi {};
+  keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth {};
+
+  # These could theoretically be used by something other than Keycloak, but
+  # there are no other quarkus apps in nixpkgs (as of 2023-08-21)
+  quarkus-systemd-notify = (fetchMavenArtifact {
+    groupId = "io.quarkiverse.systemd.notify";
+    artifactId = "quarkus-systemd-notify";
+    version = "1.0.1";
+    hash = "sha256-3I4j22jyIpokU4kdobkt6cDsALtxYFclA+DV+BqtmLY=";
+  }).passthru.jar;
+
+  quarkus-systemd-notify-deployment = (fetchMavenArtifact {
+    groupId = "io.quarkiverse.systemd.notify";
+    artifactId = "quarkus-systemd-notify-deployment";
+    version = "1.0.1";
+    hash = "sha256-xHxzBxriSd/OU8gEcDG00VRkJYPYJDfAfPh/FkQe+zg=";
+  }).passthru.jar;
+}
diff --git a/pkgs/by-name/ke/keycloak/config_vars.patch b/pkgs/by-name/ke/keycloak/config_vars.patch
new file mode 100644
index 000000000000..be2d54790c2b
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/config_vars.patch
@@ -0,0 +1,15 @@
+diff --git a/quarkus/dist/src/main/content/bin/kc.sh b/quarkus/dist/src/main/content/bin/kc.sh
+index d7be862cde..16f9aa78e0 100644
+--- a/bin/kc.sh
++++ b/bin/kc.sh
+@@ -32,8 +32,8 @@ abs_path () {
+   fi
+ }
+ 
+-SERVER_OPTS="-Dkc.home.dir='$(abs_path '..')'"
+-SERVER_OPTS="$SERVER_OPTS -Djboss.server.config.dir='$(abs_path '../conf')'"
++SERVER_OPTS="-Dkc.home.dir=$KC_HOME_DIR"
++SERVER_OPTS="$SERVER_OPTS -Djboss.server.config.dir=$KC_CONF_DIR"
+ SERVER_OPTS="$SERVER_OPTS -Djava.util.logging.manager=org.jboss.logmanager.LogManager"
+ SERVER_OPTS="$SERVER_OPTS -Dquarkus-log-max-startup-records=10000"
+ CLASSPATH_OPTS="'$(abs_path "../lib/quarkus-run.jar"):$(abs_path "../lib/bootstrap/*")'"
diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
new file mode 100644
index 000000000000..9f00a292aad4
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, lib
+, fetchurl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "keycloak-discord";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "https://github.com/wadahiro/keycloak-discord/releases/download/v${version}/keycloak-discord-${version}.jar";
+    hash = "sha256-radvUu2a6t0lbo5f/ADqy7+I/ONXB7/8pk2d1BtYzQA=";
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 "$src" "$out/keycloak-discord-$version.jar"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/wadahiro/keycloak-discord";
+    description = "Keycloak Social Login extension for Discord";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mkg20001 ];
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix b/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
new file mode 100644
index 000000000000..82e6163491ba
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
@@ -0,0 +1,33 @@
+{ maven, stdenv, lib, fetchFromGitHub }:
+
+maven.buildMavenPackage rec {
+  pname = "keycloak-metrics-spi";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "aerogear";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-iagXbsKsU4vNP9eg05bwXEo67iij3N2FF0BW50MjRGE=";
+  };
+
+  mvnHash = {
+    aarch64-linux = "sha256-zO79pRrY8TqrSK4bB8l4pl6834aFX2pidyk1j9Itz1E=`";
+    x86_64-linux = "sha256-+ySBrQ9yQ5ZxuVUh/mnHNEmugru3n8x5VR/RYEDCLAo=";
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system} for ${pname}");
+
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 -t "$out" target/keycloak-metrics-spi-*.jar
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/aerogear/keycloak-metrics-spi";
+    description = "Keycloak Service Provider that adds a metrics endpoint";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ benley ];
+    platforms = [ "aarch64-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
new file mode 100644
index 000000000000..08c95f2bacbc
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/keycloak-restrict-client-auth/default.nix
@@ -0,0 +1,28 @@
+{ maven, lib, fetchFromGitHub }:
+
+maven.buildMavenPackage rec {
+  pname = "keycloak-restrict-client-auth";
+  version = "24.0.0";
+
+  src = fetchFromGitHub {
+    owner = "sventorben";
+    repo = "keycloak-restrict-client-auth";
+    rev = "v${version}";
+    hash = "sha256-Pk0tj8cTHSBwVIzINE7GLA5b/eI97wuOTvO7UoXBStM=";
+  };
+
+  mvnHash = "sha256-Pk2yYuBqGs4k1KwaU06RQe1LpohZu0VI1pHEUBU3EUE=";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 -t "$out" target/keycloak-restrict-client-auth.jar
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/sventorben/keycloak-restrict-client-auth";
+    description = "Keycloak authenticator to restrict authorization on clients";
+    license = licenses.mit;
+    maintainers = with maintainers; [ leona ];
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
new file mode 100644
index 000000000000..bc97af7d3fae
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -0,0 +1,90 @@
+{ stdenv
+, lib
+, fetchzip
+, makeWrapper
+, jre
+, nixosTests
+, callPackage
+, confFile ? null
+, plugins ? [ ]
+, extraFeatures ? [ ]
+, disabledFeatures ? [ ]
+}:
+
+let
+  featuresSubcommand = ''
+    ${lib.optionalString (extraFeatures != [ ]) "--features=${lib.concatStringsSep "," extraFeatures}"} \
+    ${lib.optionalString (disabledFeatures != [ ]) "--features-disabled=${lib.concatStringsSep "," disabledFeatures}"}
+  '';
+in stdenv.mkDerivation rec {
+  pname = "keycloak";
+  version = "25.0.2";
+
+  src = fetchzip {
+    url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
+    hash = "sha256-DYuK1W8dXI/UUB+9HzMnjiJdpJulS3QuIpmr3AA4OLo=";
+  };
+
+  nativeBuildInputs = [ makeWrapper jre ];
+
+  patches = [
+    # Make home.dir and config.dir configurable through the
+    # KC_HOME_DIR and KC_CONF_DIR environment variables.
+    ./config_vars.patch
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+  '' + lib.optionalString (confFile != null) ''
+    install -m 0600 ${confFile} conf/keycloak.conf
+  '' + ''
+    install_plugin() {
+      if [ -d "$1" ]; then
+        find "$1" -type f \( -iname \*.ear -o -iname \*.jar \) -exec install -m 0500 "{}" "providers/" \;
+      else
+        install -m 0500 "$1" "providers/"
+      fi
+    }
+    ${lib.concatMapStringsSep "\n" (pl: "install_plugin ${lib.escapeShellArg pl}") plugins}
+  '' + ''
+    patchShebangs bin/kc.sh
+    export KC_HOME_DIR=$(pwd)
+    export KC_CONF_DIR=$(pwd)/conf
+    bin/kc.sh build ${featuresSubcommand}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r * $out
+
+    rm $out/bin/*.{ps1,bat}
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for script in $(find $out/bin -type f -executable); do
+      wrapProgram "$script" --set JAVA_HOME ${jre} --prefix PATH : ${jre}/bin
+    done
+  '';
+
+  passthru = {
+    tests = nixosTests.keycloak;
+    plugins = callPackage ./all-plugins.nix { };
+    enabledPlugins = plugins;
+  };
+
+  meta = with lib; {
+    homepage = "https://www.keycloak.org/";
+    description = "Identity and access management for modern applications and services";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.asl20;
+    platforms = jre.meta.platforms;
+    maintainers = with maintainers; [ ngerstle talyz nickcao ];
+  };
+
+}
diff --git a/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix b/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
new file mode 100644
index 000000000000..88c20e05123e
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/scim-for-keycloak/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, fetchFromGitHub
+, maven
+}:
+
+maven.buildMavenPackage rec {
+  pname = "scim-for-keycloak";
+  version = "kc-20-b1"; # When updating also update mvnHash
+
+  src = fetchFromGitHub {
+    owner = "Captain-P-Goldfish";
+    repo = "scim-for-keycloak";
+    rev = version;
+    hash = "sha256-kHjCVkcD8C0tIaMExDlyQmcWMhypisR1nyG93laB8WU=";
+  };
+
+  mvnHash = "sha256-cOuJSU57OuP+U7lI+pDD7g9HPIfZAoDPYLf+eO+XuF4=";
+
+  installPhase = ''
+    install -D "scim-for-keycloak-server/target/scim-for-keycloak-${version}.jar" "$out/scim-for-keycloak-${version}.jar"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Captain-P-Goldfish/scim-for-keycloak";
+    description = "Third party module that extends Keycloak with SCIM functionality";
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode  # dependencies
+    ];
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mkg20001 ];
+  };
+}
diff --git a/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
new file mode 100644
index 000000000000..8da97cca5495
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak/scim-keycloak-user-storage-spi/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, maven
+}:
+
+maven.buildMavenPackage {
+  pname = "scim-keycloak-user-storage-spi";
+  version = "unstable-2024-02-14";
+
+  src = fetchFromGitHub {
+    owner = "justin-stephenson";
+    repo = "scim-keycloak-user-storage-spi";
+    rev = "6c59915836d9a559983326bbb87f895324bb75e4";
+    hash = "sha256-BSso9lU542Aroxu0RIX6NARc10lGZ04A/WIWOVtdxHw=";
+  };
+
+  mvnHash = "sha256-xbGlVZl3YtbF372kCDh+UdK5pLe6C6WnGgbEXahlyLw=";
+
+  installPhase = ''
+    install -D "target/scim-user-spi-0.0.1-SNAPSHOT.jar" "$out/scim-user-spi-0.0.1-SNAPSHOT.jar"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/justin-stephenson/scim-keycloak-user-storage-spi";
+    description = "Third party module that extends Keycloak, allow for user storage in an external scimv2 server";
+    sourceProvenance = with sourceTypes; [
+      fromSource
+    ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ s1341 ];
+  };
+}
diff --git a/pkgs/servers/keycloak/all-plugins.nix b/pkgs/servers/keycloak/all-plugins.nix
deleted file mode 100644
index 2e4c97ea1cec..000000000000
--- a/pkgs/servers/keycloak/all-plugins.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ callPackage, fetchMavenArtifact }:
-
-{
-  scim-for-keycloak = callPackage ./scim-for-keycloak {};
-  scim-keycloak-user-storage-spi = callPackage ./scim-keycloak-user-storage-spi {};
-  keycloak-discord = callPackage ./keycloak-discord {};
-  keycloak-metrics-spi = callPackage ./keycloak-metrics-spi {};
-  keycloak-restrict-client-auth = callPackage ./keycloak-restrict-client-auth {};
-
-  # These could theoretically be used by something other than Keycloak, but
-  # there are no other quarkus apps in nixpkgs (as of 2023-08-21)
-  quarkus-systemd-notify = (fetchMavenArtifact {
-    groupId = "io.quarkiverse.systemd.notify";
-    artifactId = "quarkus-systemd-notify";
-    version = "1.0.1";
-    hash = "sha256-3I4j22jyIpokU4kdobkt6cDsALtxYFclA+DV+BqtmLY=";
-  }).passthru.jar;
-
-  quarkus-systemd-notify-deployment = (fetchMavenArtifact {
-    groupId = "io.quarkiverse.systemd.notify";
-    artifactId = "quarkus-systemd-notify-deployment";
-    version = "1.0.1";
-    hash = "sha256-xHxzBxriSd/OU8gEcDG00VRkJYPYJDfAfPh/FkQe+zg=";
-  }).passthru.jar;
-}
diff --git a/pkgs/servers/keycloak/config_vars.patch b/pkgs/servers/keycloak/config_vars.patch
deleted file mode 100644
index be2d54790c2b..000000000000
--- a/pkgs/servers/keycloak/config_vars.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/quarkus/dist/src/main/content/bin/kc.sh b/quarkus/dist/src/main/content/bin/kc.sh
-index d7be862cde..16f9aa78e0 100644
---- a/bin/kc.sh
-+++ b/bin/kc.sh
-@@ -32,8 +32,8 @@ abs_path () {
-   fi
- }
- 
--SERVER_OPTS="-Dkc.home.dir='$(abs_path '..')'"
--SERVER_OPTS="$SERVER_OPTS -Djboss.server.config.dir='$(abs_path '../conf')'"
-+SERVER_OPTS="-Dkc.home.dir=$KC_HOME_DIR"
-+SERVER_OPTS="$SERVER_OPTS -Djboss.server.config.dir=$KC_CONF_DIR"
- SERVER_OPTS="$SERVER_OPTS -Djava.util.logging.manager=org.jboss.logmanager.LogManager"
- SERVER_OPTS="$SERVER_OPTS -Dquarkus-log-max-startup-records=10000"
- CLASSPATH_OPTS="'$(abs_path "../lib/quarkus-run.jar"):$(abs_path "../lib/bootstrap/*")'"
diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
deleted file mode 100644
index bc97af7d3fae..000000000000
--- a/pkgs/servers/keycloak/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ stdenv
-, lib
-, fetchzip
-, makeWrapper
-, jre
-, nixosTests
-, callPackage
-, confFile ? null
-, plugins ? [ ]
-, extraFeatures ? [ ]
-, disabledFeatures ? [ ]
-}:
-
-let
-  featuresSubcommand = ''
-    ${lib.optionalString (extraFeatures != [ ]) "--features=${lib.concatStringsSep "," extraFeatures}"} \
-    ${lib.optionalString (disabledFeatures != [ ]) "--features-disabled=${lib.concatStringsSep "," disabledFeatures}"}
-  '';
-in stdenv.mkDerivation rec {
-  pname = "keycloak";
-  version = "25.0.2";
-
-  src = fetchzip {
-    url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
-    hash = "sha256-DYuK1W8dXI/UUB+9HzMnjiJdpJulS3QuIpmr3AA4OLo=";
-  };
-
-  nativeBuildInputs = [ makeWrapper jre ];
-
-  patches = [
-    # Make home.dir and config.dir configurable through the
-    # KC_HOME_DIR and KC_CONF_DIR environment variables.
-    ./config_vars.patch
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-  '' + lib.optionalString (confFile != null) ''
-    install -m 0600 ${confFile} conf/keycloak.conf
-  '' + ''
-    install_plugin() {
-      if [ -d "$1" ]; then
-        find "$1" -type f \( -iname \*.ear -o -iname \*.jar \) -exec install -m 0500 "{}" "providers/" \;
-      else
-        install -m 0500 "$1" "providers/"
-      fi
-    }
-    ${lib.concatMapStringsSep "\n" (pl: "install_plugin ${lib.escapeShellArg pl}") plugins}
-  '' + ''
-    patchShebangs bin/kc.sh
-    export KC_HOME_DIR=$(pwd)
-    export KC_CONF_DIR=$(pwd)/conf
-    bin/kc.sh build ${featuresSubcommand}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -r * $out
-
-    rm $out/bin/*.{ps1,bat}
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    for script in $(find $out/bin -type f -executable); do
-      wrapProgram "$script" --set JAVA_HOME ${jre} --prefix PATH : ${jre}/bin
-    done
-  '';
-
-  passthru = {
-    tests = nixosTests.keycloak;
-    plugins = callPackage ./all-plugins.nix { };
-    enabledPlugins = plugins;
-  };
-
-  meta = with lib; {
-    homepage = "https://www.keycloak.org/";
-    description = "Identity and access management for modern applications and services";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.asl20;
-    platforms = jre.meta.platforms;
-    maintainers = with maintainers; [ ngerstle talyz nickcao ];
-  };
-
-}
diff --git a/pkgs/servers/keycloak/keycloak-discord/default.nix b/pkgs/servers/keycloak/keycloak-discord/default.nix
deleted file mode 100644
index 9f00a292aad4..000000000000
--- a/pkgs/servers/keycloak/keycloak-discord/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-}:
-
-stdenv.mkDerivation rec {
-  pname = "keycloak-discord";
-  version = "0.5.0";
-
-  src = fetchurl {
-    url = "https://github.com/wadahiro/keycloak-discord/releases/download/v${version}/keycloak-discord-${version}.jar";
-    hash = "sha256-radvUu2a6t0lbo5f/ADqy7+I/ONXB7/8pk2d1BtYzQA=";
-  };
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 "$src" "$out/keycloak-discord-$version.jar"
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/wadahiro/keycloak-discord";
-    description = "Keycloak Social Login extension for Discord";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mkg20001 ];
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-  };
-}
diff --git a/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix b/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
deleted file mode 100644
index 82e6163491ba..000000000000
--- a/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ maven, stdenv, lib, fetchFromGitHub }:
-
-maven.buildMavenPackage rec {
-  pname = "keycloak-metrics-spi";
-  version = "5.0.0";
-
-  src = fetchFromGitHub {
-    owner = "aerogear";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-iagXbsKsU4vNP9eg05bwXEo67iij3N2FF0BW50MjRGE=";
-  };
-
-  mvnHash = {
-    aarch64-linux = "sha256-zO79pRrY8TqrSK4bB8l4pl6834aFX2pidyk1j9Itz1E=`";
-    x86_64-linux = "sha256-+ySBrQ9yQ5ZxuVUh/mnHNEmugru3n8x5VR/RYEDCLAo=";
-  }.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system} for ${pname}");
-
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 -t "$out" target/keycloak-metrics-spi-*.jar
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/aerogear/keycloak-metrics-spi";
-    description = "Keycloak Service Provider that adds a metrics endpoint";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ benley ];
-    platforms = [ "aarch64-linux" "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/servers/keycloak/keycloak-restrict-client-auth/default.nix b/pkgs/servers/keycloak/keycloak-restrict-client-auth/default.nix
deleted file mode 100644
index 08c95f2bacbc..000000000000
--- a/pkgs/servers/keycloak/keycloak-restrict-client-auth/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ maven, lib, fetchFromGitHub }:
-
-maven.buildMavenPackage rec {
-  pname = "keycloak-restrict-client-auth";
-  version = "24.0.0";
-
-  src = fetchFromGitHub {
-    owner = "sventorben";
-    repo = "keycloak-restrict-client-auth";
-    rev = "v${version}";
-    hash = "sha256-Pk0tj8cTHSBwVIzINE7GLA5b/eI97wuOTvO7UoXBStM=";
-  };
-
-  mvnHash = "sha256-Pk2yYuBqGs4k1KwaU06RQe1LpohZu0VI1pHEUBU3EUE=";
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 -t "$out" target/keycloak-restrict-client-auth.jar
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/sventorben/keycloak-restrict-client-auth";
-    description = "Keycloak authenticator to restrict authorization on clients";
-    license = licenses.mit;
-    maintainers = with maintainers; [ leona ];
-  };
-}
diff --git a/pkgs/servers/keycloak/scim-for-keycloak/default.nix b/pkgs/servers/keycloak/scim-for-keycloak/default.nix
deleted file mode 100644
index 88c20e05123e..000000000000
--- a/pkgs/servers/keycloak/scim-for-keycloak/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, fetchFromGitHub
-, maven
-}:
-
-maven.buildMavenPackage rec {
-  pname = "scim-for-keycloak";
-  version = "kc-20-b1"; # When updating also update mvnHash
-
-  src = fetchFromGitHub {
-    owner = "Captain-P-Goldfish";
-    repo = "scim-for-keycloak";
-    rev = version;
-    hash = "sha256-kHjCVkcD8C0tIaMExDlyQmcWMhypisR1nyG93laB8WU=";
-  };
-
-  mvnHash = "sha256-cOuJSU57OuP+U7lI+pDD7g9HPIfZAoDPYLf+eO+XuF4=";
-
-  installPhase = ''
-    install -D "scim-for-keycloak-server/target/scim-for-keycloak-${version}.jar" "$out/scim-for-keycloak-${version}.jar"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/Captain-P-Goldfish/scim-for-keycloak";
-    description = "Third party module that extends Keycloak with SCIM functionality";
-    sourceProvenance = with sourceTypes; [
-      fromSource
-      binaryBytecode  # dependencies
-    ];
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ mkg20001 ];
-  };
-}
diff --git a/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix
deleted file mode 100644
index 8da97cca5495..000000000000
--- a/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, fetchFromGitHub
-, maven
-}:
-
-maven.buildMavenPackage {
-  pname = "scim-keycloak-user-storage-spi";
-  version = "unstable-2024-02-14";
-
-  src = fetchFromGitHub {
-    owner = "justin-stephenson";
-    repo = "scim-keycloak-user-storage-spi";
-    rev = "6c59915836d9a559983326bbb87f895324bb75e4";
-    hash = "sha256-BSso9lU542Aroxu0RIX6NARc10lGZ04A/WIWOVtdxHw=";
-  };
-
-  mvnHash = "sha256-xbGlVZl3YtbF372kCDh+UdK5pLe6C6WnGgbEXahlyLw=";
-
-  installPhase = ''
-    install -D "target/scim-user-spi-0.0.1-SNAPSHOT.jar" "$out/scim-user-spi-0.0.1-SNAPSHOT.jar"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/justin-stephenson/scim-keycloak-user-storage-spi";
-    description = "Third party module that extends Keycloak, allow for user storage in an external scimv2 server";
-    sourceProvenance = with sourceTypes; [
-      fromSource
-    ];
-    license = licenses.mit;
-    maintainers = with maintainers; [ s1341 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac46300f6fdc..b98892da9b87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25513,8 +25513,6 @@ with pkgs;
 
   kapowbang = callPackage ../servers/kapowbang { };
 
-  keycloak = callPackage ../servers/keycloak { };
-
   knot-dns = callPackage ../servers/dns/knot-dns { };
   knot-resolver = callPackage ../servers/dns/knot-resolver {
     systemd = systemdMinimal; # in closure already anyway
