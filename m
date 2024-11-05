From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] factorio-space-age: name drv -space-age, rather than -experimental
Date: Tue, 05 Nov 2024 11:26:34 +0000
Message-ID: <353803.patch.c49ef33687fe@nixpkgs.nixlore.dev>
In-Reply-To: <353803@nixpkgs.nixlore.dev>
References: <353803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353803/commits/c49ef33687fe5f81a1c897143b7d197662c3ce6b
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8387c1626d200274e5beb968c81327726f057a86)
---
 pkgs/by-name/fa/factorio/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index f36793011248..4a2363497f8e 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -176,7 +176,8 @@ let
   modDir = factorio-utils.mkModDirDrv mods mods-dat;
 
   base = with actual; {
-    pname = "factorio-${releaseType}";
+    # remap -expansion to -space-age to better match the attr name in nixpkgs.
+    pname = "factorio-${if releaseType == "expansion" then "space-age" else releaseType}";
     inherit version src;
 
     preferLocalBuild = true;
