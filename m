From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] atlassian-bamboo: nixfmt
Date: Sat, 02 Nov 2024 03:27:19 +0000
Message-ID: <353049.patch.fc9ad16b74c6@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/fc9ad16b74c641cdf1ac63c5059f2db1a7b171bc
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/bamboo.nix | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/atlassian/bamboo.nix b/pkgs/servers/atlassian/bamboo.nix
index 9df4a0ed055e..c80bf1adf2c6 100644
--- a/pkgs/servers/atlassian/bamboo.nix
+++ b/pkgs/servers/atlassian/bamboo.nix
@@ -1,8 +1,11 @@
-{ stdenvNoCC, lib, fetchurl, mysql_jdbc
-, withMysql ? true
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  mysql_jdbc,
+  withMysql ? true,
 }:
 
-
 stdenvNoCC.mkDerivation rec {
   pname = "atlassian-bamboo";
   version = "9.6.4";
@@ -12,16 +15,18 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-Gd4+rH/40s9AvJi/waEVfVwWtT0H3bSlknNV6wxGpNg=";
   };
 
-  buildPhase = ''
-    echo "bamboo.home=/run/bamboo/home" > atlassian-bamboo/WEB-INF/classes/bamboo-init.properties
-    mv conf/server.xml conf/server.xml.dist
-    ln -sf /run/atlassian-bamboo/server.xml conf/server.xml
-    rm -r logs; ln -sf /run/atlassian-bamboo/logs/ .
-    rm -r temp; ln -sf /run/atlassian-bamboo/temp/ .
-    rm -r work; ln -sf /run/atlassian-bamboo/work/ .
-  '' + lib.optionalString withMysql ''
-    cp -v ${mysql_jdbc}/share/java/*jar atlassian-bamboo/lib/
-  '';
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
 
   installPhase = ''
     cp -rva . $out
