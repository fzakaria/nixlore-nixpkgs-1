From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/nextcloud: fix notify_push test
Date: Sun, 15 Dec 2024 21:44:03 +0000
Message-ID: <365442.patch.f6b7e8f6258d@nixpkgs.nixlore.dev>
In-Reply-To: <365442@nixpkgs.nixlore.dev>
References: <365442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365442/commits/f6b7e8f6258dfc38caeaf6d1a6128b8bd880bdf7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/with-postgresql-and-redis.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index 43d8a74b3db8..17cdd38330a1 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -38,6 +38,7 @@ runTest (
             config.dbtype = "pgsql";
             notify_push = {
               enable = true;
+              bendDomainToLocalhost = true;
               logLevel = "debug";
             };
             extraAppsEnable = true;
