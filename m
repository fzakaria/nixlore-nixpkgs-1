From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.timescaledb: fix build, bump postgres version
Date: Sun, 13 Oct 2024 08:22:57 +0000
Message-ID: <348214.patch.df3ae6ee5cc2@nixpkgs.nixlore.dev>
In-Reply-To: <348214@nixpkgs.nixlore.dev>
References: <348214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348214/commits/df3ae6ee5cc21822d04755fd2baa3df00b75eacf
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/timescaledb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/timescaledb.nix b/nixos/tests/timescaledb.nix
index ba0a3cec6076..8ee788daeac7 100644
--- a/nixos/tests/timescaledb.nix
+++ b/nixos/tests/timescaledb.nix
@@ -83,7 +83,7 @@ let
     '';
 
   };
-  applicablePostgresqlVersions = filterAttrs (_: value: versionAtLeast value.version "12") postgresql-versions;
+  applicablePostgresqlVersions = filterAttrs (_: value: versionAtLeast value.version "14") postgresql-versions;
 in
 mapAttrs'
   (name: package: {
