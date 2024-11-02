From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] atlassian-bamboo: move to pkgs/by-name
Date: Sat, 02 Nov 2024 03:27:23 +0000
Message-ID: <353049.patch.9ea5a81dfbaf@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/9ea5a81dfbaf163e4e56af34c8c45c8311995ee1
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlassian-bamboo/package.nix | 43 ++++++++++++++++++++
 pkgs/servers/atlassian/bamboo.nix            | 43 --------------------
 pkgs/top-level/all-packages.nix              |  1 -
 3 files changed, 43 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/at/atlassian-bamboo/package.nix
 delete mode 100644 pkgs/servers/atlassian/bamboo.nix

diff --git a/pkgs/by-name/at/atlassian-bamboo/package.nix b/pkgs/by-name/at/atlassian-bamboo/package.nix
new file mode 100644
index 000000000000..c80bf1adf2c6
--- /dev/null
+++ b/pkgs/by-name/at/atlassian-bamboo/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  mysql_jdbc,
+  withMysql ? true,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "atlassian-bamboo";
+  version = "9.6.4";
+
+  src = fetchurl {
+    url = "https://product-downloads.atlassian.com/software/bamboo/downloads/atlassian-bamboo-${version}.tar.gz";
+    hash = "sha256-Gd4+rH/40s9AvJi/waEVfVwWtT0H3bSlknNV6wxGpNg=";
+  };
+
+  buildPhase =
+    ''
+      echo "bamboo.home=/run/bamboo/home" > atlassian-bamboo/WEB-INF/classes/bamboo-init.properties
+      mv conf/server.xml conf/server.xml.dist
+      ln -sf /run/atlassian-bamboo/server.xml conf/server.xml
+      rm -r logs; ln -sf /run/atlassian-bamboo/logs/ .
+      rm -r temp; ln -sf /run/atlassian-bamboo/temp/ .
+      rm -r work; ln -sf /run/atlassian-bamboo/work/ .
+    ''
+    + lib.optionalString withMysql ''
+      cp -v ${mysql_jdbc}/share/java/*jar atlassian-bamboo/lib/
+    '';
+
+  installPhase = ''
+    cp -rva . $out
+    patchShebangs $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Bamboo Data Center is a continuous delivery server";
+    homepage = "https://www.atlassian.com/software/bamboo";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = with licenses; [ unfree ];
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/servers/atlassian/bamboo.nix b/pkgs/servers/atlassian/bamboo.nix
deleted file mode 100644
index c80bf1adf2c6..000000000000
--- a/pkgs/servers/atlassian/bamboo.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchurl,
-  mysql_jdbc,
-  withMysql ? true,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "atlassian-bamboo";
-  version = "9.6.4";
-
-  src = fetchurl {
-    url = "https://product-downloads.atlassian.com/software/bamboo/downloads/atlassian-bamboo-${version}.tar.gz";
-    hash = "sha256-Gd4+rH/40s9AvJi/waEVfVwWtT0H3bSlknNV6wxGpNg=";
-  };
-
-  buildPhase =
-    ''
-      echo "bamboo.home=/run/bamboo/home" > atlassian-bamboo/WEB-INF/classes/bamboo-init.properties
-      mv conf/server.xml conf/server.xml.dist
-      ln -sf /run/atlassian-bamboo/server.xml conf/server.xml
-      rm -r logs; ln -sf /run/atlassian-bamboo/logs/ .
-      rm -r temp; ln -sf /run/atlassian-bamboo/temp/ .
-      rm -r work; ln -sf /run/atlassian-bamboo/work/ .
-    ''
-    + lib.optionalString withMysql ''
-      cp -v ${mysql_jdbc}/share/java/*jar atlassian-bamboo/lib/
-    '';
-
-  installPhase = ''
-    cp -rva . $out
-    patchShebangs $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Bamboo Data Center is a continuous delivery server";
-    homepage = "https://www.atlassian.com/software/bamboo";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = with licenses; [ unfree ];
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ae20f332ec2..37e90b61256e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23977,7 +23977,6 @@ with pkgs;
 
   appdaemon = callPackage ../servers/home-assistant/appdaemon.nix { };
 
-  atlassian-bamboo = callPackage ../servers/atlassian/bamboo.nix { };
   atlassian-confluence = callPackage ../servers/atlassian/confluence.nix { };
   atlassian-crowd = callPackage ../servers/atlassian/crowd.nix { };
   atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
