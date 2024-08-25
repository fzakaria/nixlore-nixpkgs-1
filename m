From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apacheHttpdPackages.mod_jk: 1.2.49 -> 1.2.50
Date: Sun, 25 Aug 2024 10:06:53 +0000
Message-ID: <337216.patch.dd663dbf6248@nixpkgs.nixlore.dev>
In-Reply-To: <337216@nixpkgs.nixlore.dev>
References: <337216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337216/commits/dd663dbf624821e30f9a763ab9631e5d83fcf543
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tomcat.apache.org/connectors-doc/miscellaneous/changelog.html
---
 .../http/apache-modules/mod_jk/default.nix    | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_jk/default.nix b/pkgs/servers/http/apache-modules/mod_jk/default.nix
index 22a50ea8feb6..fd66cd09fb51 100644
--- a/pkgs/servers/http/apache-modules/mod_jk/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_jk/default.nix
@@ -1,14 +1,20 @@
-{ lib, stdenv, fetchurl, apacheHttpd, jdk }:
+{ lib, stdenv, autoreconfHook, fetchFromGitHub, apacheHttpd, jdk }:
 
 stdenv.mkDerivation rec {
   pname = "mod_jk";
-  version = "1.2.49";
+  version = "1.2.50";
 
-  src = fetchurl {
-    url = "mirror://apache/tomcat/tomcat-connectors/jk/tomcat-connectors-${version}-src.tar.gz";
-    hash = "sha256-Q8sCg8koeOnU7xEGMdvSvra1VxPBJ84EMZCyswh1fpw=";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "tomcat-connectors";
+    rev = "refs/tags/JK_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-hlwlx7Sb4oeZIzHQYOC3e9xEZK9u6ZG8Q2U/XdKMe3U=";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [ apacheHttpd jdk ];
+
   configureFlags = [
     "--with-apxs=${apacheHttpd.dev}/bin/apxs"
     "--with-java-home=${jdk}"
@@ -19,18 +25,20 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/modules
     cp apache-2.0/mod_jk.so $out/modules
-  '';
 
-  buildInputs = [ apacheHttpd jdk ];
+    runHook postInstall
+  '';
 
-  meta = with lib; {
+  meta = {
     description = "Provides web server plugins to connect web servers with Tomcat";
     homepage = "https://tomcat.apache.org/download-connectors.cgi";
     changelog = "https://tomcat.apache.org/connectors-doc/miscellaneous/changelog.html";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ anthonyroussel ];
-    platforms = platforms.unix;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+    platforms = lib.platforms.unix;
   };
 }
