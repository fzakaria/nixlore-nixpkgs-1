From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] atlassian-confluence: nixfmt
Date: Sat, 02 Nov 2024 03:27:20 +0000
Message-ID: <353049.patch.70610fab9a4d@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/70610fab9a4d3615d4140749a4de3158520eaa8e
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/confluence.nix | 98 +++++++++++++++------------
 1 file changed, 55 insertions(+), 43 deletions(-)

diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
index a4a547c8b161..5f879c030d67 100644
--- a/pkgs/servers/atlassian/confluence.nix
+++ b/pkgs/servers/atlassian/confluence.nix
@@ -1,51 +1,63 @@
-{ stdenvNoCC, lib, fetchurl, mysql_jdbc ? null
-, enableSSO ? false
-, crowdProperties ? null
-, withMysql ? true
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  mysql_jdbc ? null,
+  enableSSO ? false,
+  crowdProperties ? null,
+  withMysql ? true,
 }:
 
 assert withMysql -> (mysql_jdbc != null);
 
-lib.warnIf (crowdProperties != null) "Using `crowdProperties` is deprecated!"
-(stdenvNoCC.mkDerivation rec {
-  pname = "atlassian-confluence";
-  version = "9.0.1";
+lib.warnIf (crowdProperties != null) "Using `crowdProperties` is deprecated!" (
+  stdenvNoCC.mkDerivation rec {
+    pname = "atlassian-confluence";
+    version = "9.0.1";
 
-  src = fetchurl {
-    url = "https://product-downloads.atlassian.com/software/confluence/downloads/${pname}-${version}.tar.gz";
-    hash = "sha256-WCshWmJaTfyjRLaXUtkDuXHO5eEhHa/rDCPVFSLd3aU=";
-  };
+    src = fetchurl {
+      url = "https://product-downloads.atlassian.com/software/confluence/downloads/${pname}-${version}.tar.gz";
+      hash = "sha256-WCshWmJaTfyjRLaXUtkDuXHO5eEhHa/rDCPVFSLd3aU=";
+    };
 
-  buildPhase = ''
-    echo "confluence.home=/run/confluence/home" > confluence/WEB-INF/classes/confluence-init.properties
-    mv conf/server.xml conf/server.xml.dist
-    ln -sf /run/confluence/home/deploy conf/Standalone
-    ln -sf /run/confluence/server.xml conf/server.xml
-    rm -r logs; ln -sf /run/confluence/logs/ .
-    rm -r work; ln -sf /run/confluence/work/ .
-    rm -r temp; ln -sf /run/confluence/temp/ .
-  '' + lib.optionalString enableSSO ''
-    substituteInPlace confluence/WEB-INF/classes/seraph-config.xml \
-      --replace com.atlassian.confluence.user.ConfluenceAuthenticator\
-                com.atlassian.confluence.user.ConfluenceCrowdSSOAuthenticator
-  '' + lib.optionalString (crowdProperties != null) ''
-    cat <<EOF > confluence/WEB-INF/classes/crowd.properties
-    ${crowdProperties}
-    EOF
-  '' + lib.optionalString withMysql ''
-    cp -v ${mysql_jdbc}/share/java/*jar confluence/WEB-INF/lib/
-  '';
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
 
-  installPhase = ''
-    cp -rva . $out
-    patchShebangs $out/bin
-  '';
+    installPhase = ''
+      cp -rva . $out
+      patchShebangs $out/bin
+    '';
 
-  meta = with lib; {
-    description = "Team collaboration software written in Java and mainly used in corporate environments";
-    homepage = "https://www.atlassian.com/software/confluence";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ willibutz ciil ];
-  };
-})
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
