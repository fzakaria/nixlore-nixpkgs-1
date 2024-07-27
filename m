From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/direnv: stop uneccesary build
Date: Sat, 27 Jul 2024 20:10:15 +0000
Message-ID: <330498.patch.c6f73686d6c7@nixpkgs.nixlore.dev>
In-Reply-To: <330498@nixpkgs.nixlore.dev>
References: <330498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330498/commits/c6f73686d6c7968acfd7b880235bacccf711f94d
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/direnv.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index 8b2b6f7aa95a..7aeeb9db2065 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -102,13 +102,13 @@ in
         else
           [
             #direnv has a fish library which sources direnv for some reason
-            (cfg.package.overrideAttrs (old: {
-              installPhase =
-                (old.installPhase or "")
-                + ''
-                  rm -rf $out/share/fish
-                '';
-            }))
+            (pkgs.symlinkJoin {
+              inherit (cfg.package) name;
+              paths = [ cfg.package ];
+              postBuild = ''
+                rm -rf $out/share/fish
+              '';
+            })
           ];
 
       variables = {
