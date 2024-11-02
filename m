From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] atlassian-crowd: nixfmt
Date: Sat, 02 Nov 2024 03:27:21 +0000
Message-ID: <353049.patch.5a8e833fe58f@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/5a8e833fe58fa78f65e6220147ecfba1be175ff3
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/crowd.nix | 110 +++++++++++++++++--------------
 1 file changed, 60 insertions(+), 50 deletions(-)

diff --git a/pkgs/servers/atlassian/crowd.nix b/pkgs/servers/atlassian/crowd.nix
index 44c44a0d2681..fa5d232e46ba 100644
--- a/pkgs/servers/atlassian/crowd.nix
+++ b/pkgs/servers/atlassian/crowd.nix
@@ -1,50 +1,60 @@
-{ lib, stdenv, fetchurl, home ? "/var/lib/crowd"
-, port ? 8092, proxyUrl ? null, openidPassword ? "WILL_NEVER_BE_SET" }:
-
-lib.warnIf (openidPassword != "WILL_NEVER_BE_SET") "Using `crowdProperties` is deprecated!"
-(stdenv.mkDerivation rec {
-  pname = "atlassian-crowd";
-  version = "5.0.1";
-
-  src = fetchurl {
-    url = "https://www.atlassian.com/software/crowd/downloads/binary/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ccXSNuiXP0+b9WObboikqVd0nKH0Fi2gMVEF3+WAx5M=";
-  };
-
-  buildPhase = ''
-    mv apache-tomcat/conf/server.xml apache-tomcat/conf/server.xml.dist
-    ln -s /run/atlassian-crowd/server.xml apache-tomcat/conf/server.xml
-
-    rm -rf apache-tomcat/{logs,work}
-    ln -s /run/atlassian-crowd/logs apache-tomcat/logs
-    ln -s /run/atlassian-crowd/work apache-tomcat/work
-
-    ln -s /run/atlassian-crowd/database database
-
-    substituteInPlace apache-tomcat/bin/startup.sh --replace start run
-
-    echo "crowd.home=${home}" > crowd-webapp/WEB-INF/classes/crowd-init.properties
-    substituteInPlace build.properties \
-      --replace "openidserver.url=http://localhost:8095/openidserver" \
-                "openidserver.url=http://localhost:${toString port}/openidserver"
-    substituteInPlace crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
-      --replace "http://localhost:8095/" \
-                "http://localhost:${toString port}/"
-    sed -r -i crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
-      -e 's,application.password\s+password,application.password ${openidPassword},'
-  '' + lib.optionalString (proxyUrl != null) ''
-    sed -i crowd-openidserver-webapp/WEB-INF/classes/crowd.properties \
-      -e 's,http://localhost:${toString port}/openidserver,${proxyUrl}/openidserver,'
-  '';
-
-  installPhase = ''
-    cp -rva . $out
-  '';
-
-  meta = with lib; {
-    description = "Single sign-on and identity management tool";
-    homepage = "https://www.atlassian.com/software/crowd";
-    license = licenses.unfree;
-    maintainers = [ ];
-  };
-})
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
