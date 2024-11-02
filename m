From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] atlassian-confluence: move to pkgs/by-name
Date: Sat, 02 Nov 2024 03:27:24 +0000
Message-ID: <353049.patch.ce7044d43c47@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/ce7044d43c47eb2d35cd3d8afbd472cf48457488
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../at/atlassian-confluence/package.nix       | 63 +++++++++++++++++++
 pkgs/servers/atlassian/confluence.nix         | 63 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 63 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/at/atlassian-confluence/package.nix
 delete mode 100644 pkgs/servers/atlassian/confluence.nix

diff --git a/pkgs/by-name/at/atlassian-confluence/package.nix b/pkgs/by-name/at/atlassian-confluence/package.nix
new file mode 100644
index 000000000000..5f879c030d67
--- /dev/null
+++ b/pkgs/by-name/at/atlassian-confluence/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  mysql_jdbc ? null,
+  enableSSO ? false,
+  crowdProperties ? null,
+  withMysql ? true,
+}:
+
+assert withMysql -> (mysql_jdbc != null);
+
+lib.warnIf (crowdProperties != null) "Using `crowdProperties` is deprecated!" (
+  stdenvNoCC.mkDerivation rec {
+    pname = "atlassian-confluence";
+    version = "9.0.1";
+
+    src = fetchurl {
+      url = "https://product-downloads.atlassian.com/software/confluence/downloads/${pname}-${version}.tar.gz";
+      hash = "sha256-WCshWmJaTfyjRLaXUtkDuXHO5eEhHa/rDCPVFSLd3aU=";
+    };
+
+    buildPhase =
+      ''
+        echo "confluence.home=/run/confluence/home" > confluence/WEB-INF/classes/confluence-init.properties
+        mv conf/server.xml conf/server.xml.dist
+        ln -sf /run/confluence/home/deploy conf/Standalone
+        ln -sf /run/confluence/server.xml conf/server.xml
+        rm -r logs; ln -sf /run/confluence/logs/ .
+        rm -r work; ln -sf /run/confluence/work/ .
+        rm -r temp; ln -sf /run/confluence/temp/ .
+      ''
+      + lib.optionalString enableSSO ''
+        substituteInPlace confluence/WEB-INF/classes/seraph-config.xml \
+          --replace com.atlassian.confluence.user.ConfluenceAuthenticator\
+                    com.atlassian.confluence.user.ConfluenceCrowdSSOAuthenticator
+      ''
+      + lib.optionalString (crowdProperties != null) ''
+        cat <<EOF > confluence/WEB-INF/classes/crowd.properties
+        ${crowdProperties}
+        EOF
+      ''
+      + lib.optionalString withMysql ''
+        cp -v ${mysql_jdbc}/share/java/*jar confluence/WEB-INF/lib/
+      '';
+
+    installPhase = ''
+      cp -rva . $out
+      patchShebangs $out/bin
+    '';
+
+    meta = with lib; {
+      description = "Team collaboration software written in Java and mainly used in corporate environments";
+      homepage = "https://www.atlassian.com/software/confluence";
+      sourceProvenance = with sourceTypes; [ binaryBytecode ];
+      license = licenses.unfree;
+      maintainers = with maintainers; [
+        willibutz
+        ciil
+      ];
+    };
+  }
+)
diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
deleted file mode 100644
index 5f879c030d67..000000000000
--- a/pkgs/servers/atlassian/confluence.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchurl,
-  mysql_jdbc ? null,
-  enableSSO ? false,
-  crowdProperties ? null,
-  withMysql ? true,
-}:
-
-assert withMysql -> (mysql_jdbc != null);
-
-lib.warnIf (crowdProperties != null) "Using `crowdProperties` is deprecated!" (
-  stdenvNoCC.mkDerivation rec {
-    pname = "atlassian-confluence";
-    version = "9.0.1";
-
-    src = fetchurl {
-      url = "https://product-downloads.atlassian.com/software/confluence/downloads/${pname}-${version}.tar.gz";
-      hash = "sha256-WCshWmJaTfyjRLaXUtkDuXHO5eEhHa/rDCPVFSLd3aU=";
-    };
-
-    buildPhase =
-      ''
-        echo "confluence.home=/run/confluence/home" > confluence/WEB-INF/classes/confluence-init.properties
-        mv conf/server.xml conf/server.xml.dist
-        ln -sf /run/confluence/home/deploy conf/Standalone
-        ln -sf /run/confluence/server.xml conf/server.xml
-        rm -r logs; ln -sf /run/confluence/logs/ .
-        rm -r work; ln -sf /run/confluence/work/ .
-        rm -r temp; ln -sf /run/confluence/temp/ .
-      ''
-      + lib.optionalString enableSSO ''
-        substituteInPlace confluence/WEB-INF/classes/seraph-config.xml \
-          --replace com.atlassian.confluence.user.ConfluenceAuthenticator\
-                    com.atlassian.confluence.user.ConfluenceCrowdSSOAuthenticator
-      ''
-      + lib.optionalString (crowdProperties != null) ''
-        cat <<EOF > confluence/WEB-INF/classes/crowd.properties
-        ${crowdProperties}
-        EOF
-      ''
-      + lib.optionalString withMysql ''
-        cp -v ${mysql_jdbc}/share/java/*jar confluence/WEB-INF/lib/
-      '';
-
-    installPhase = ''
-      cp -rva . $out
-      patchShebangs $out/bin
-    '';
-
-    meta = with lib; {
-      description = "Team collaboration software written in Java and mainly used in corporate environments";
-      homepage = "https://www.atlassian.com/software/confluence";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.unfree;
-      maintainers = with maintainers; [
-        willibutz
-        ciil
-      ];
-    };
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37e90b61256e..f4f634cb93ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23977,7 +23977,6 @@ with pkgs;
 
   appdaemon = callPackage ../servers/home-assistant/appdaemon.nix { };
 
-  atlassian-confluence = callPackage ../servers/atlassian/confluence.nix { };
   atlassian-crowd = callPackage ../servers/atlassian/crowd.nix { };
   atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
 
