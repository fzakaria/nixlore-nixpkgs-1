From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mariadb_112: init at 11.2.3
Date: Fri, 12 Apr 2024 21:57:56 +0000
Message-ID: <303723.patch.8e725148d3af@nixpkgs.nixlore.dev>
In-Reply-To: <303723@nixpkgs.nixlore.dev>
References: <303723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303723/commits/8e725148d3af44bd83f1f5c3c27a7c001dd0c6b6
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/kb/en/changes-improvements-in-mariadb-11-2/
---
 pkgs/servers/sql/mariadb/default.nix | 7 +++++++
 pkgs/top-level/all-packages.nix      | 1 +
 2 files changed, 8 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 3ff31ba1d3ab..ec2912e95eba 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -274,4 +274,11 @@ in
       inherit (self.darwin) cctools;
       inherit (self.darwin.apple_sdk.frameworks) CoreServices;
     };
+    mariadb_112 = self.callPackage generic {
+      # Supported until 2024-11-21
+      version = "11.2.3";
+      hash = "sha256-FKC7oMKEfrP2mkY39VeY+KvhCQTNHdIomcmwo5xD418=";
+      inherit (self.darwin) cctools;
+      inherit (self.darwin.apple_sdk.frameworks) CoreServices;
+    };
   }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a6145760cd7..08d786daedd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26417,6 +26417,7 @@ with pkgs;
     mariadb_106
     mariadb_1011
     mariadb_110
+    mariadb_112
   ;
   mariadb = mariadb_1011;
   mariadb-embedded = mariadb.override { withEmbedded = true; };
