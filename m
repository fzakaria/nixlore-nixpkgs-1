From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] apacheHttpdPackages.mod_jk: rename from tomcat_connectors
Date: Thu, 21 Mar 2024 20:44:49 +0000
Message-ID: <297826.patch.e0a905ef96e5@nixpkgs.nixlore.dev>
In-Reply-To: <297826@nixpkgs.nixlore.dev>
References: <297826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297826/commits/e0a905ef96e58f8ec1d7cecfcfba63e31ef61d69
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-servers/apache-httpd/default.nix      |  2 +-
 .../http/apache-modules/mod_jk/default.nix    | 35 +++++++++++++++++++
 .../tomcat-connectors/default.nix             | 35 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 +--
 5 files changed, 39 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/servers/http/apache-modules/mod_jk/default.nix
 delete mode 100644 pkgs/servers/http/apache-modules/tomcat-connectors/default.nix

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 4d49b29efff6..5dd28a1db00e 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -435,7 +435,7 @@ in
         example = literalExpression ''
           [
             "proxy_connect"
-            { name = "jk"; path = "''${pkgs.tomcat_connectors}/modules/mod_jk.so"; }
+            { name = "jk"; path = "''${pkgs.apacheHttpdPackages.mod_jk}/modules/mod_jk.so"; }
           ]
         '';
         description = ''
diff --git a/pkgs/servers/http/apache-modules/mod_jk/default.nix b/pkgs/servers/http/apache-modules/mod_jk/default.nix
new file mode 100644
index 000000000000..7ece04513682
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_jk/default.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchurl, apacheHttpd, jdk }:
+
+stdenv.mkDerivation rec {
+  pname = "mod_jk";
+  version = "1.2.49";
+
+  src = fetchurl {
+    url = "mirror://apache/tomcat/tomcat-connectors/jk/tomcat-connectors-${version}-src.tar.gz";
+    hash = "sha256-Q8sCg8koeOnU7xEGMdvSvra1VxPBJ84EMZCyswh1fpw=";
+  };
+
+  configureFlags = [
+    "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+    "--with-java-home=${jdk}"
+  ];
+
+  setSourceRoot = ''
+    sourceRoot=$(echo */native)
+  '';
+
+  installPhase = ''
+    mkdir -p $out/modules
+    cp apache-2.0/mod_jk.so $out/modules
+  '';
+
+  buildInputs = [ apacheHttpd jdk ];
+
+  meta = with lib; {
+    description = "Provides web server plugins to connect web servers with Tomcat";
+    homepage = "https://tomcat.apache.org/download-connectors.cgi";
+    changelog = "https://tomcat.apache.org/connectors-doc/miscellaneous/changelog.html";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/http/apache-modules/tomcat-connectors/default.nix b/pkgs/servers/http/apache-modules/tomcat-connectors/default.nix
deleted file mode 100644
index 4607ccc9b141..000000000000
--- a/pkgs/servers/http/apache-modules/tomcat-connectors/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchurl, apacheHttpd, jdk }:
-
-stdenv.mkDerivation rec {
-  pname = "tomcat-connectors";
-  version = "1.2.49";
-
-  src = fetchurl {
-    url = "mirror://apache/tomcat/tomcat-connectors/jk/${pname}-${version}-src.tar.gz";
-    hash = "sha256-Q8sCg8koeOnU7xEGMdvSvra1VxPBJ84EMZCyswh1fpw=";
-  };
-
-  configureFlags = [
-    "--with-apxs=${apacheHttpd.dev}/bin/apxs"
-    "--with-java-home=${jdk}"
-  ];
-
-  setSourceRoot = ''
-    sourceRoot=$(echo */native)
-  '';
-
-  installPhase = ''
-    mkdir -p $out/modules
-    cp apache-2.0/mod_jk.so $out/modules
-  '';
-
-  buildInputs = [ apacheHttpd jdk ];
-
-  meta = with lib; {
-    description = "Provides web server plugins to connect web servers with Tomcat";
-    homepage = "https://tomcat.apache.org/download-connectors.cgi";
-    changelog = "https://tomcat.apache.org/connectors-doc/miscellaneous/changelog.html";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 104b13076b4c..1496fad15bb2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1288,6 +1288,7 @@ mapAliases ({
   tkcvs = tkrev; # Added 2022-03-07
   tokodon = plasma5Packages.tokodon;
   tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
+  tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-06-07
   tootle = throw "'tootle' has been removed as it is not maintained upstream. Consider using 'tuba' instead"; # Added 2024-02-11
   tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
   transfig = fig2dev; # Added 2022-02-15
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd3557c324cb..15bde2b5ba77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25413,6 +25413,8 @@ with pkgs;
     php = pkgs.php.override { inherit apacheHttpd; };
 
     subversion = pkgs.subversion.override { httpServer = true; inherit apacheHttpd; };
+
+    mod_jk = callPackage ../servers/http/apache-modules/mod_jk { };
   } // lib.optionalAttrs config.allowAliases {
     mod_evasive = throw "mod_evasive is not supported on Apache httpd 2.4";
     mod_wsgi  = self.mod_wsgi2;
@@ -26097,8 +26099,6 @@ with pkgs;
 
   pulseeffects-legacy = callPackage ../applications/audio/pulseeffects-legacy { };
 
-  tomcat_connectors = callPackage ../servers/http/apache-modules/tomcat-connectors { };
-
   tomcat-native = callPackage ../servers/http/tomcat/tomcat-native.nix { };
 
   pies = callPackage ../servers/pies { };
