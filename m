From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] atlassian-jira: nixfmt
Date: Sat, 02 Nov 2024 03:27:22 +0000
Message-ID: <353049.patch.6b4b392eefef@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/6b4b392eefeff119073007e31813bb464042504f
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/jira.nix | 46 +++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
index 8b6dfe23e275..e95f4dd5e5eb 100644
--- a/pkgs/servers/atlassian/jira.nix
+++ b/pkgs/servers/atlassian/jira.nix
@@ -1,9 +1,10 @@
-{ stdenv
-, lib
-, fetchurl
-, gawk
-, enableSSO ? false
-, makeWrapper
+{
+  stdenv,
+  lib,
+  fetchurl,
+  gawk,
+  enableSSO ? false,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,19 +18,21 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildPhase = ''
-    mv conf/server.xml conf/server.xml.dist
-    ln -sf /run/atlassian-jira/server.xml conf/server.xml
-    rm -r logs; ln -sf /run/atlassian-jira/logs/ .
-    rm -r work; ln -sf /run/atlassian-jira/work/ .
-    rm -r temp; ln -sf /run/atlassian-jira/temp/ .
-    substituteInPlace bin/check-java.sh \
-      --replace "awk" "${gawk}/bin/gawk"
-  '' + lib.optionalString enableSSO ''
-    substituteInPlace atlassian-jira/WEB-INF/classes/seraph-config.xml \
-      --replace com.atlassian.jira.security.login.JiraSeraphAuthenticator \
-                com.atlassian.jira.security.login.SSOSeraphAuthenticator
-  '';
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
 
   installPhase = ''
     cp -rva . $out
@@ -39,6 +42,9 @@ stdenv.mkDerivation rec {
     description = "Proprietary issue tracking product, also providing project management functions";
     homepage = "https://www.atlassian.com/software/jira";
     license = licenses.unfree;
-    maintainers = with maintainers; [ ciil megheaiulian ];
+    maintainers = with maintainers; [
+      ciil
+      megheaiulian
+    ];
   };
 }
