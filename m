From: "Kosyrev Serge" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/nixops/default.nix
Date: Thu, 18 Jan 2024 21:47:11 +0000
Message-ID: <281883.patch.53922b1bd51f@nixpkgs.nixlore.dev>
In-Reply-To: <281883@nixpkgs.nixlore.dev>
References: <281883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281883/commits/53922b1bd51f7f9a7cf1018953c0f5046d8a25c5
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @roberth

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/nixops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 6aa06053b1a8..51394c62cafc 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -44,7 +44,7 @@ let
     };
   }));
 in lib.mapAttrs
-  (name: plugnames: withPlugins (ps: map (k: builtins.getAttr k ps) plugnames) )
+  (name: plugnames: withPlugins (ps: map (k: ps.${k}) plugnames) )
   {
     minimal      = [];
     aws          = [ "nixops-aws" ];
