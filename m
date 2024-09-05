From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcu: disable build on hydra
Date: Thu, 05 Sep 2024 18:45:06 +0000
Message-ID: <339869.patch.fe0a5507a81d@nixpkgs.nixlore.dev>
In-Reply-To: <339869@nixpkgs.nixlore.dev>
References: <339869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339869/commits/fe0a5507a81d6e77fbb127046ee8882f62596730
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rcu uses requireFile as src, so it cannot be built on Hydra
---
 pkgs/by-name/rc/rcu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index d792eee00af3..489bdefbb136 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -148,5 +148,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "http://www.davisr.me/projects/rcu/";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ OPNA2608 ];
+    hydraPlatforms = [ ]; # requireFile used as src
   };
 }
