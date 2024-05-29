From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetty_11: remove
Date: Wed, 29 May 2024 09:04:14 +0000
Message-ID: <315562.patch.f8229cecb29a@nixpkgs.nixlore.dev>
In-Reply-To: <315562@nixpkgs.nixlore.dev>
References: <315562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315562/commits/f8229cecb29a755cc078bf07d26f6a10df3c0e1c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

January 1st, 2024 marked the end of community support for the Jetty 10 and 11 releases.

See https://jetty.org/download.html
---
 pkgs/servers/http/jetty/11.x.nix    |  4 ----
 pkgs/servers/http/jetty/12.x.nix    |  4 ----
 pkgs/servers/http/jetty/common.nix  | 30 -----------------------------
 pkgs/servers/http/jetty/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 +
 pkgs/top-level/all-packages.nix     |  3 +--
 6 files changed, 29 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/servers/http/jetty/11.x.nix
 delete mode 100644 pkgs/servers/http/jetty/12.x.nix
 delete mode 100644 pkgs/servers/http/jetty/common.nix
 create mode 100644 pkgs/servers/http/jetty/default.nix

diff --git a/pkgs/servers/http/jetty/11.x.nix b/pkgs/servers/http/jetty/11.x.nix
deleted file mode 100644
index 0744d76a32d1..000000000000
--- a/pkgs/servers/http/jetty/11.x.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "11.0.20";
-  hash = "sha256-qOpIWht7Q8zjNRiHvpN5SBy+hOhddhgor5S55gWxHlQ=";
-}
diff --git a/pkgs/servers/http/jetty/12.x.nix b/pkgs/servers/http/jetty/12.x.nix
deleted file mode 100644
index e35533d547a9..000000000000
--- a/pkgs/servers/http/jetty/12.x.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "12.0.9";
-  hash = "sha256-+/pn6Q24QDTaK+Slr+B17fshEXXh6sO1DWRuFGfi2h0=";
-}
diff --git a/pkgs/servers/http/jetty/common.nix b/pkgs/servers/http/jetty/common.nix
deleted file mode 100644
index 7c35430e23c1..000000000000
--- a/pkgs/servers/http/jetty/common.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ version, hash }:
-
-{ lib, stdenvNoCC, fetchurl }:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "jetty";
-
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
-    inherit hash;
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out
-    mv etc lib modules start.jar $out
-  '';
-
-  meta = with lib; {
-    description = "A Web server and javax.servlet container";
-    homepage = "https://eclipse.dev/jetty/";
-    platforms = platforms.all;
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = with licenses; [ asl20 epl10 ];
-    maintainers = with maintainers; [ emmanuelrosa anthonyroussel ];
-  };
-}
diff --git a/pkgs/servers/http/jetty/default.nix b/pkgs/servers/http/jetty/default.nix
new file mode 100644
index 000000000000..959f06dac5a5
--- /dev/null
+++ b/pkgs/servers/http/jetty/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenvNoCC, fetchurl }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "jetty";
+  version = "12.0.9";
+
+  src = fetchurl {
+    url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
+    hash = "sha256-+/pn6Q24QDTaK+Slr+B17fshEXXh6sO1DWRuFGfi2h0=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out
+    mv etc lib modules start.jar $out
+  '';
+
+  meta = with lib; {
+    description = "A Web server and javax.servlet container";
+    homepage = "https://eclipse.dev/jetty/";
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = with licenses; [ asl20 epl10 ];
+    maintainers = with maintainers; [ emmanuelrosa anthonyroussel ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4f54816185f0..c64e002d8157 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -581,6 +581,7 @@ mapAliases ({
   jami-client-qt = jami-client; # Added 2022-11-06
   jami-client = jami; # Added 2023-02-10
   jami-daemon = jami.daemon; # Added 2023-02-10
+  jetty_11 = throw "jetty_11 goes end of life in 2024/01"; # Added 2024-05-29
   jfbpdf = throw "'jfbpdf' has been removed, because it depends on an outdated and insecure version of mupdf"; # Added 2023-06-27
   jfbview = throw "'jfbview' has been removed, because it depends on an outdated and insecure version of mupdf"; # Added 2023-06-27
   jira-cli = throw "jira-cli was removed because it is no longer maintained"; # Added 2023-02-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b644950f1661..079d87503178 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25800,9 +25800,8 @@ with pkgs;
 
   jboss_mysql_jdbc = callPackage ../servers/http/jboss/jdbc/mysql { };
 
+  jetty_12 = callPackage ../servers/http/jetty { };
   jetty = jetty_12;
-  jetty_12 = callPackage ../servers/http/jetty/12.x.nix { };
-  jetty_11 = callPackage ../servers/http/jetty/11.x.nix { };
 
   jibri = callPackage ../servers/jibri { };
 
