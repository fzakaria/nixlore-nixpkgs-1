From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/direnv: remove old option removal error
Date: Sat, 27 Jul 2024 20:10:16 +0000
Message-ID: <330498.patch.008173588b9a@nixpkgs.nixlore.dev>
In-Reply-To: <330498@nixpkgs.nixlore.dev>
References: <330498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330498/commits/008173588b9ad455bb67fe57ef8d746542d4f733
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/direnv.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index 7aeeb9db2065..f0932c413f15 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -62,14 +62,6 @@ in
     };
   };
 
-  imports = [
-    (lib.mkRemovedOptionModule [
-      "programs"
-      "direnv"
-      "persistDerivations"
-    ] "persistDerivations was removed as it is no longer necessary")
-  ];
-
   config = lib.mkIf cfg.enable {
 
     programs = {
