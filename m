From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/automx2: use `DynamicUser=` for service
Date: Thu, 02 Jan 2025 00:16:37 +0000
Message-ID: <370074.patch.c4060c4fb3f8@nixpkgs.nixlore.dev>
In-Reply-To: <370074@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074/commits/c4060c4fb3f87a33fe9908452d7ecf924cd4e4ed
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 90a235815bf8..723db548d4a2 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -93,6 +93,7 @@ in
         }/bin/flask run --host=127.0.0.1 --port=${toString cfg.port}";
         Restart = "always";
         StateDirectory = "automx2";
+        DynamicUser = true;
         User = "automx2";
         WorkingDirectory = "/var/lib/automx2";
       };
@@ -102,14 +103,6 @@ in
       };
       wantedBy = [ "multi-user.target" ];
     };
-
-    users = {
-      groups.automx2 = { };
-      users.automx2 = {
-        group = "automx2";
-        isSystemUser = true;
-      };
-    };
   };
 
   imports = [
