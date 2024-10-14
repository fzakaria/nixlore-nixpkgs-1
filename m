From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] percona: correct licensing information
Date: Mon, 14 Oct 2024 14:01:07 +0000
Message-ID: <348537.patch.922b9ac6a68d@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/922b9ac6a68dca51c86d65a159931f60e68a8f20
X-GitHub-Login: yuanwang-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corrects the partially wrong change from #313931, all Oracle MySQL
derivates are actually GPLv2 only.
---
 pkgs/servers/sql/percona-server/8_0.nix          | 2 +-
 pkgs/servers/sql/percona-server/8_4.nix          | 2 +-
 pkgs/tools/backup/percona-xtrabackup/generic.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
index a82a4fe8d7a7..1d1a64e31643 100644
--- a/pkgs/servers/sql/percona-server/8_0.nix
+++ b/pkgs/servers/sql/percona-server/8_0.nix
@@ -192,7 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
       MySQL® that provides superior performance, scalability and instrumentation.
       Long-term support release.
     '';
-    license = licenses.gpl2Plus;
+    license = licenses.gpl2Only;
     maintainers = teams.flyingcircus.members;
     platforms = platforms.unix;
   };
diff --git a/pkgs/servers/sql/percona-server/8_4.nix b/pkgs/servers/sql/percona-server/8_4.nix
index 6ed5e077b40a..0b68f84d4b12 100644
--- a/pkgs/servers/sql/percona-server/8_4.nix
+++ b/pkgs/servers/sql/percona-server/8_4.nix
@@ -214,7 +214,7 @@ stdenv.mkDerivation (finalAttrs: {
       MySQL® that provides superior performance, scalability and instrumentation.
       Long-term support release.
     '';
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     maintainers = teams.flyingcircus.members;
     platforms = platforms.unix;
   };
diff --git a/pkgs/tools/backup/percona-xtrabackup/generic.nix b/pkgs/tools/backup/percona-xtrabackup/generic.nix
index fdb5d9f701f4..3f4cdd86cf10 100644
--- a/pkgs/tools/backup/percona-xtrabackup/generic.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/generic.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Non-blocking backup tool for MySQL";
     homepage = "http://www.percona.com/software/percona-xtrabackup";
-    license = licenses.lgpl2;
+    license = licenses.gpl2Only;
     platforms = platforms.linux;
     maintainers = teams.flyingcircus.members ++ [ maintainers.izorkin ];
   };
