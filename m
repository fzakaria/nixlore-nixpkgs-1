From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rcu: disable build on hydra
Date: Fri, 20 Sep 2024 12:08:41 +0000
Message-ID: <343253.patch.d6475d262d03@nixpkgs.nixlore.dev>
In-Reply-To: <343253@nixpkgs.nixlore.dev>
References: <343253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343253/commits/d6475d262d03af4181b5b493ff78dbfb5edc4d1a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rcu uses requireFile as src, so it cannot be built on Hydra

(cherry picked from commit fe0a5507a81d6e77fbb127046ee8882f62596730)
---
 pkgs/by-name/rc/rcu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 2f5387f51dfd..26a30f2cac53 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -149,5 +149,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "http://www.davisr.me/projects/rcu/";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ OPNA2608 ];
+    hydraPlatforms = [ ]; # requireFile used as src
   };
 }
