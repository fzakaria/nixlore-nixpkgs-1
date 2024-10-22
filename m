From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] factorio-space-age: name drv -space-age, rather than -experimental
Date: Tue, 22 Oct 2024 18:42:13 +0000
Message-ID: <350528.patch.8387c1626d20@nixpkgs.nixlore.dev>
In-Reply-To: <350528@nixpkgs.nixlore.dev>
References: <350528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350528/commits/8387c1626d200274e5beb968c81327726f057a86
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 221f7548432f..c9b30b31b461 100644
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
