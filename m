From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pnpm: remove `with lib;`
Date: Wed, 16 Oct 2024 17:18:01 +0000
Message-ID: <349093.patch.02c8c757b84d@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093/commits/02c8c757b84d9fed12354a49b463a30324b17577
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/generic.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 1c6c1dfec6d3..0eb8467a4274 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -77,16 +77,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       );
     };
 
-  meta = with lib; {
+  meta = {
     description = "Fast, disk space efficient package manager for JavaScript";
     homepage = "https://pnpm.io/";
     changelog = "https://github.com/pnpm/pnpm/releases/tag/v${finalAttrs.version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       Scrumplex
       gepbird
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     mainProgram = "pnpm";
   };
 })
