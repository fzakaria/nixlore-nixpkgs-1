From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/locate: only set LOCATE_PATH for findutils locate
Date: Tue, 11 Jun 2024 13:48:33 +0000
Message-ID: <319069.patch.51d9d476d9e0@nixpkgs.nixlore.dev>
In-Reply-To: <319069@nixpkgs.nixlore.dev>
References: <319069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319069/commits/51d9d476d9e03dc2106481ff9bba12fa2bfa12c5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For plocate/mlocate it causes the results to be printed twice.

(cherry picked from commit dec5ef74b0e913d87f4bf1ab5f02622f9b9292e9)
---
 nixos/modules/misc/locate.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 84c711c2b4ef..bca350b4bf62 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -227,7 +227,9 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    environment.variables.LOCATE_PATH = cfg.output;
+    environment.variables = lib.mkIf isFindutils {
+      LOCATE_PATH = cfg.output;
+    };
 
     environment.etc = {
       # write /etc/updatedb.conf for manual calls to `updatedb`
