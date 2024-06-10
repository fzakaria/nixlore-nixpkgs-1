From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/locate: only set LOCATE_PATH for findutils locate
Date: Mon, 10 Jun 2024 22:28:20 +0000
Message-ID: <318919.patch.dec5ef74b0e9@nixpkgs.nixlore.dev>
In-Reply-To: <318919@nixpkgs.nixlore.dev>
References: <318919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318919/commits/dec5ef74b0e913d87f4bf1ab5f02622f9b9292e9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For plocate/mlocate it causes the results to be printed twice.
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
