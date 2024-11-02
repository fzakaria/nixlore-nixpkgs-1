From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] atlassian-jira: move to pkgs/by-name
Date: Sat, 02 Nov 2024 03:27:26 +0000
Message-ID: <353049.patch.c1e60ad9ace3@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/c1e60ad9ace3e0c81494bc95a8bcbfcda2a783a1
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlassian-jira/package.nix | 50 ++++++++++++++++++++++
 pkgs/servers/atlassian/jira.nix            | 50 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/at/atlassian-jira/package.nix
 delete mode 100644 pkgs/servers/atlassian/jira.nix

diff --git a/pkgs/by-name/at/atlassian-jira/package.nix b/pkgs/by-name/at/atlassian-jira/package.nix
new file mode 100644
index 000000000000..e95f4dd5e5eb
--- /dev/null
+++ b/pkgs/by-name/at/atlassian-jira/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  gawk,
+  enableSSO ? false,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "atlassian-jira";
+  version = "9.17.1";
+
+  src = fetchurl {
+    url = "https://product-downloads.atlassian.com/software/jira/downloads/atlassian-jira-software-${version}.tar.gz";
+    hash = "sha256-hSwPVYIN1/BG6d8UepopLEMExjwDg/w/Bwj9k27nmDQ=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase =
+    ''
+      mv conf/server.xml conf/server.xml.dist
+      ln -sf /run/atlassian-jira/server.xml conf/server.xml
+      rm -r logs; ln -sf /run/atlassian-jira/logs/ .
+      rm -r work; ln -sf /run/atlassian-jira/work/ .
+      rm -r temp; ln -sf /run/atlassian-jira/temp/ .
+      substituteInPlace bin/check-java.sh \
+        --replace "awk" "${gawk}/bin/gawk"
+    ''
+    + lib.optionalString enableSSO ''
+      substituteInPlace atlassian-jira/WEB-INF/classes/seraph-config.xml \
+        --replace com.atlassian.jira.security.login.JiraSeraphAuthenticator \
+                  com.atlassian.jira.security.login.SSOSeraphAuthenticator
+    '';
+
+  installPhase = ''
+    cp -rva . $out
+  '';
+
+  meta = with lib; {
+    description = "Proprietary issue tracking product, also providing project management functions";
+    homepage = "https://www.atlassian.com/software/jira";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      ciil
+      megheaiulian
+    ];
+  };
+}
diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
deleted file mode 100644
index e95f4dd5e5eb..000000000000
--- a/pkgs/servers/atlassian/jira.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  gawk,
-  enableSSO ? false,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "atlassian-jira";
-  version = "9.17.1";
-
-  src = fetchurl {
-    url = "https://product-downloads.atlassian.com/software/jira/downloads/atlassian-jira-software-${version}.tar.gz";
-    hash = "sha256-hSwPVYIN1/BG6d8UepopLEMExjwDg/w/Bwj9k27nmDQ=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildPhase =
-    ''
-      mv conf/server.xml conf/server.xml.dist
-      ln -sf /run/atlassian-jira/server.xml conf/server.xml
-      rm -r logs; ln -sf /run/atlassian-jira/logs/ .
-      rm -r work; ln -sf /run/atlassian-jira/work/ .
-      rm -r temp; ln -sf /run/atlassian-jira/temp/ .
-      substituteInPlace bin/check-java.sh \
-        --replace "awk" "${gawk}/bin/gawk"
-    ''
-    + lib.optionalString enableSSO ''
-      substituteInPlace atlassian-jira/WEB-INF/classes/seraph-config.xml \
-        --replace com.atlassian.jira.security.login.JiraSeraphAuthenticator \
-                  com.atlassian.jira.security.login.SSOSeraphAuthenticator
-    '';
-
-  installPhase = ''
-    cp -rva . $out
-  '';
-
-  meta = with lib; {
-    description = "Proprietary issue tracking product, also providing project management functions";
-    homepage = "https://www.atlassian.com/software/jira";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
-      ciil
-      megheaiulian
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4752deacc405..bb32fd6cb55e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23977,8 +23977,6 @@ with pkgs;
 
   appdaemon = callPackage ../servers/home-assistant/appdaemon.nix { };
 
-  atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
-
   cadvisor = callPackage ../servers/monitoring/cadvisor { };
 
   cassandra_3_0 = callPackage ../servers/nosql/cassandra/3.0.nix {
