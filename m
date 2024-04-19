From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/knot: use module system to combine settings option
Date: Fri, 19 Apr 2024 15:27:24 +0000
Message-ID: <305334.patch.c89298825406@nixpkgs.nixlore.dev>
In-Reply-To: <305334@nixpkgs.nixlore.dev>
References: <305334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305334/commits/c89298825406e4ac8e487b7967bf5810e55235ed
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 490ba58dd7a5687a5cde953161a5bcb198261012)
---
 nixos/modules/services/networking/knot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index 54aaf4e6fe67..f2413a89b955 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -166,7 +166,7 @@ in {
       };
 
       settings = mkOption {
-        type = types.attrs;
+        type = types.submodule { freeformType = types.attrs; };
         default = {};
         description = lib.mdDoc ''
           Extra configuration as nix values.
