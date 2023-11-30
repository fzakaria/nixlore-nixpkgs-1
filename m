From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] pkgs/top-level/release-outpaths.nix: never attempt to build unfree packages, most of them are broken
Date: Thu, 30 Nov 2023 04:13:58 +0000
Message-ID: <271101.patch.89b93a966229@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/89b93a966229bd23fa8a7ed3ea449a254c84f321
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Hydra does not build unfree packages an astonishing proportion
of them are broken yet not marked meta.broken.
---
 pkgs/top-level/release-outpaths.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index 854fb8a361dc..6b789116474f 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -36,7 +36,7 @@ let
         config = {
           allowAliases = false;
           allowBroken = includeBroken;
-          allowUnfree = true;
+          allowUnfree = false;
           allowInsecurePredicate = x: true;
           checkMeta = checkMeta;
 
@@ -49,7 +49,8 @@ let
             in
             if builtins.elem reason fatalErrors
             then abort errormsg
-            else if !includeBroken && builtins.elem reason [ "broken" ]
+            # hydra does not build unfree packages, so tons of them are broken yet not marked meta.broken.
+            else if !includeBroken && builtins.elem reason [ "broken" "unfree" ]
             then throw "broken"
             else true;
 
