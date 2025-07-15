From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix: fix build for zabbix74
Date: Tue, 15 Jul 2025 12:40:14 +0000
Message-ID: <425409.patch.2867b465b57a@nixpkgs.nixlore.dev>
In-Reply-To: <425409@nixpkgs.nixlore.dev>
References: <425409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425409/commits/2867b465b57a40ab34e146519828e53eb698687e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add conditional for pcre2 starting at version 7.4

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/servers/monitoring/zabbix/agent.nix  | 3 ++-
 pkgs/servers/monitoring/zabbix/agent2.nix | 3 ++-
 pkgs/servers/monitoring/zabbix/proxy.nix  | 3 ++-
 pkgs/servers/monitoring/zabbix/server.nix | 3 ++-
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/agent.nix b/pkgs/servers/monitoring/zabbix/agent.nix
index ae6e5618167d..aeae46821891 100644
--- a/pkgs/servers/monitoring/zabbix/agent.nix
+++ b/pkgs/servers/monitoring/zabbix/agent.nix
@@ -6,6 +6,7 @@
   libiconv,
   openssl,
   pcre,
+  pcre2,
 }:
 
 import ./versions.nix (
@@ -23,7 +24,7 @@ import ./versions.nix (
     buildInputs = [
       libiconv
       openssl
-      pcre
+      (if (lib.versions.major version >= "7" && lib.versions.minor version >= "4") then pcre2 else pcre)
     ];
 
     configureFlags = [
diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index e4e009cc64a7..1bd5bae89d3a 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -7,6 +7,7 @@
   libiconv,
   openssl,
   pcre,
+  pcre2,
   zlib,
 }:
 
@@ -36,7 +37,7 @@ import ./versions.nix (
     buildInputs = [
       libiconv
       openssl
-      pcre
+      (if (lib.versions.major version >= "7" && lib.versions.minor version >= "4") then pcre2 else pcre)
       zlib
     ];
 
diff --git a/pkgs/servers/monitoring/zabbix/proxy.nix b/pkgs/servers/monitoring/zabbix/proxy.nix
index 65cc2c024e1a..cd66c2997046 100644
--- a/pkgs/servers/monitoring/zabbix/proxy.nix
+++ b/pkgs/servers/monitoring/zabbix/proxy.nix
@@ -8,6 +8,7 @@
   libiconv,
   openssl,
   pcre,
+  pcre2,
   zlib,
   buildPackages,
   odbcSupport ? true,
@@ -61,7 +62,7 @@ import ./versions.nix (
         libevent
         libiconv
         openssl
-        pcre
+        (if (lib.versions.major version >= "7" && lib.versions.minor version >= "4") then pcre2 else pcre)
         zlib
       ]
       ++ optional odbcSupport unixODBC
diff --git a/pkgs/servers/monitoring/zabbix/server.nix b/pkgs/servers/monitoring/zabbix/server.nix
index 54968b0bd4ff..a45d0a52eda9 100644
--- a/pkgs/servers/monitoring/zabbix/server.nix
+++ b/pkgs/servers/monitoring/zabbix/server.nix
@@ -10,6 +10,7 @@
   libxml2,
   openssl,
   pcre,
+  pcre2,
   zlib,
   jabberSupport ? true,
   iksemel,
@@ -58,7 +59,7 @@ import ./versions.nix (
         libiconv
         libxml2
         openssl
-        pcre
+        (if (lib.versions.major version >= "7" && lib.versions.minor version >= "4") then pcre2 else pcre)
         zlib
       ]
       ++ optional odbcSupport unixODBC
