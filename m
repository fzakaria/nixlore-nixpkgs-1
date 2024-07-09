From: "AsbjornOlling" <asbjornolling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildNimPackage: add windows to platforms
Date: Tue, 09 Jul 2024 09:20:18 +0000
Message-ID: <325792.patch.eabc02424b49@nixpkgs.nixlore.dev>
In-Reply-To: <325792@nixpkgs.nixlore.dev>
References: <325792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325792/commits/eabc02424b496af458cfe8654279780fcc7022a6
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since fixing the nixbuild patch to un-break cross compilation for
windows, it is now possible to use buildNimPackage to build windows binaries
---
 pkgs/development/compilers/nim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 0ac32994b00d..513a810adba4 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -303,7 +303,7 @@ in {
         meta = nim'.meta // {
           description = nim'.meta.description
             + " (${targetPlatformConfig} wrapper)";
-          platforms = with lib.platforms; unix ++ genode;
+          platforms = with lib.platforms; unix ++ genode ++ windows;
         };
       });
 in {
