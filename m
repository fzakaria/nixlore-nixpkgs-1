From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] atlassian-crowd: move to pkgs/by-name
Date: Sat, 02 Nov 2024 03:27:25 +0000
Message-ID: <353049.patch.499a7de7d4b5@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/499a7de7d4b5b6c5863f31e21222942a026c4b38
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlassian-crowd/package.nix | 60 +++++++++++++++++++++
 pkgs/servers/atlassian/crowd.nix            | 60 ---------------------
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 60 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/at/atlassian-crowd/package.nix
 delete mode 100644 pkgs/servers/atlassian/crowd.nix

diff --git a/pkgs/by-name/at/atlassian-crowd/package.nix b/pkgs/by-name/at/atlassian-crowd/package.nix
new file mode 100644
index 000000000000..fa5d232e46ba
--- /dev/null
+++ b/pkgs/by-name/at/atlassian-crowd/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  home ? "/var/lib/crowd",
+  port ? 8092,
+  proxyUrl ? null,
+  openidPassword ? "WILL_NEVER_BE_SET",
+}:
+
+lib.warnIf (openidPassword != "WILL_NEVER_BE_SET") "Using `crowdProperties` is deprecated!" (
+  stdenv.mkDerivation rec {
+    pname = "atlassian-crowd";
+    version = "5.0.1";
+
+    src = fetchurl {
+      url = "https://www.atlassian.com/software/crowd/downloads/binary/${pname}-${version}.tar.gz";
+      sha256 = "sha256-ccXSNuiXP0+b9WObboikqVd0nKH0Fi2gMVEF3+WAx5M=";
+    };
+
+    buildPhase =
+      ''
+        mv apache-tomcat/conf/server.xml apache-tomcat/conf/server.xml.dist
+        ln -s /run/atlassian-crowd/server.xml apache-tomcat/conf/server.xml
+
+        rm -rf apache-tomcat/{logs,work}
+        ln -s /run/atlassian-crowd/logs apache-tomcat/logs
+        ln -s /run/atlassian-crowd/work apache-tomcat/work
+
+        ln -s /run/atlassian-crowd/database database
+
+        substituteInPlace apache-tomcat/bin/startup.sh --replace start run
+
+        echo "crowd.home=${home}" > crowd-webapp/WEB-INF/classes/crowd-init.properties
+        substituteInPlace build.properties \
+          --replace "openidserver.url=http://localhost:8095/openidserver" \
+                    "openidserver.url=http://localhost:${toString port}/openidserver"
+        substituteInPlace crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
+          --replace "http://localhost:8095/" \
+                    "http://localhost:${toString port}/"
+        sed -r -i crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
+          -e 's,application.password\s+password,application.password ${openidPassword},'
+      ''
+      + lib.optionalString (proxyUrl != null) ''
+        sed -i crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
+          -e 's,http://localhost:${toString port}/openidserver,${proxyUrl}/openidserver,'
+      '';
+
+    installPhase = ''
+      cp -rva . $out
+    '';
+
+    meta = with lib; {
+      description = "Single sign-on and identity management tool";
+      homepage = "https://www.atlassian.com/software/crowd";
+      license = licenses.unfree;
+      maintainers = [ ];
+    };
+  }
+)
diff --git a/pkgs/servers/atlassian/crowd.nix b/pkgs/servers/atlassian/crowd.nix
deleted file mode 100644
index fa5d232e46ba..000000000000
--- a/pkgs/servers/atlassian/crowd.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  home ? "/var/lib/crowd",
-  port ? 8092,
-  proxyUrl ? null,
-  openidPassword ? "WILL_NEVER_BE_SET",
-}:
-
-lib.warnIf (openidPassword != "WILL_NEVER_BE_SET") "Using `crowdProperties` is deprecated!" (
-  stdenv.mkDerivation rec {
-    pname = "atlassian-crowd";
-    version = "5.0.1";
-
-    src = fetchurl {
-      url = "https://www.atlassian.com/software/crowd/downloads/binary/${pname}-${version}.tar.gz";
-      sha256 = "sha256-ccXSNuiXP0+b9WObboikqVd0nKH0Fi2gMVEF3+WAx5M=";
-    };
-
-    buildPhase =
-      ''
-        mv apache-tomcat/conf/server.xml apache-tomcat/conf/server.xml.dist
-        ln -s /run/atlassian-crowd/server.xml apache-tomcat/conf/server.xml
-
-        rm -rf apache-tomcat/{logs,work}
-        ln -s /run/atlassian-crowd/logs apache-tomcat/logs
-        ln -s /run/atlassian-crowd/work apache-tomcat/work
-
-        ln -s /run/atlassian-crowd/database database
-
-        substituteInPlace apache-tomcat/bin/startup.sh --replace start run
-
-        echo "crowd.home=${home}" > crowd-webapp/WEB-INF/classes/crowd-init.properties
-        substituteInPlace build.properties \
-          --replace "openidserver.url=http://localhost:8095/openidserver" \
-                    "openidserver.url=http://localhost:${toString port}/openidserver"
-        substituteInPlace crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
-          --replace "http://localhost:8095/" \
-                    "http://localhost:${toString port}/"
-        sed -r -i crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
-          -e 's,application.password\s+password,application.password ${openidPassword},'
-      ''
-      + lib.optionalString (proxyUrl != null) ''
-        sed -i crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
-          -e 's,http://localhost:${toString port}/openidserver,${proxyUrl}/openidserver,'
-      '';
-
-    installPhase = ''
-      cp -rva . $out
-    '';
-
-    meta = with lib; {
-      description = "Single sign-on and identity management tool";
-      homepage = "https://www.atlassian.com/software/crowd";
-      license = licenses.unfree;
-      maintainers = [ ];
-    };
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4f634cb93ed..4752deacc405 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23977,7 +23977,6 @@ with pkgs;
 
   appdaemon = callPackage ../servers/home-assistant/appdaemon.nix { };
 
-  atlassian-crowd = callPackage ../servers/atlassian/crowd.nix { };
   atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
 
   cadvisor = callPackage ../servers/monitoring/cadvisor { };
