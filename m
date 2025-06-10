From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_118: init at 11.8.2
Date: Tue, 10 Jun 2025 06:02:32 +0000
Message-ID: <415490.patch.795db5146d83@nixpkgs.nixlore.dev>
In-Reply-To: <415490@nixpkgs.nixlore.dev>
References: <415490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415490/commits/795db5146d838ab605c57b3013651614714407b6
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://mariadb.com/kb/en/what-is-mariadb-118/
---
 pkgs/servers/sql/mariadb/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix      | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index ef9cbc751256..269ec9514881 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -383,4 +383,9 @@ self: {
     version = "11.4.7";
     hash = "sha256-vyBofKEvp+/ajficqx8qZhKIzqQaz49TGJtp1SlDR9A=";
   };
+  mariadb_118 = self.callPackage generic {
+    # Supported until 2028-06-04
+    version = "11.8.2";
+    hash = "sha256-shYs316TF9ioYhy+2oOZkyT8CsiUQhDhSrtf4Kn+o+8=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 899a667a781e..6c278b305f24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10607,6 +10607,7 @@ with pkgs;
     mariadb_106
     mariadb_1011
     mariadb_114
+    mariadb_118
     ;
   mariadb = mariadb_1011;
   mariadb-embedded = mariadb.override { withEmbedded = true; };
