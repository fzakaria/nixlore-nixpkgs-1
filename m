From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotop: remove `with lib;` from meta
Date: Tue, 15 Apr 2025 16:14:48 +0000
Message-ID: <398900.patch.c9cf436d68bd@nixpkgs.nixlore.dev>
In-Reply-To: <398900@nixpkgs.nixlore.dev>
References: <398900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398900/commits/c9cf436d68bd5fb4642497bbda8e2d4f634354bf
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gotop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
index e0c1ffffa372..d61e7432ce10 100644
--- a/pkgs/tools/system/gotop/default.nix
+++ b/pkgs/tools/system/gotop/default.nix
@@ -44,12 +44,12 @@ buildGoModule (finalAttrs: {
     installManPage gotop.1
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Terminal based graphical activity monitor inspired by gtop and vtop";
     homepage = "https://github.com/xxxserxxx/gotop";
     changelog = "https://github.com/xxxserxxx/gotop/raw/v${finalAttrs.version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ maintainers.magnetophon ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.magnetophon ];
     mainProgram = "gotop";
   };
 })
